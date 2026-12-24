using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
class Disk {
 static byte[] d=new byte[1760*512];
 static int R(int a){return d[a]<<24|d[a+1]<<16|d[a+2]<<8|d[a+3];}
 static void W(int a,int v){for(int i=3;i>=0;i--){d[a+i]=(byte)v;v>>=8;}}
 static void Check(int b,int pos){
   int sum=0;
   for(int i=0;i<512;i+=4)sum=unchecked(sum+R(b+i));
   W(b+pos,unchecked(-sum));
 }
 static void Name(int b,string s){
   d[b+432]=(byte)s.Length;
   Encoding.ASCII.GetBytes(s).CopyTo(d,b+433);
 }
 static void Raw(byte[] file,string loader){
   byte[] boot=File.ReadAllBytes(loader);
   if(boot.Length>1024 || boot.Length<20 || file.Length<2 || file.Length>393216)
     throw new Exception("Raw entry requires 2 to 393216 bytes and a valid boot block.");
   boot.CopyTo(d,0);
   if(R(0)!=0x444f5300 || R(16)!=0)throw new Exception("Incorrect loader.");
   W(16,(file.Length+511)&~511);
   file.CopyTo(d,1024);
   ulong sum=0;
   for(int i=0;i<1024;i+=4){sum+=(uint)R(i);sum=(uint)sum+(sum>>32);}
   W(4,~(int)sum);
 }
 static void Ofs(byte[] file,string name){
   if(file.Length<4 || file[0]!=0 || file[1]!=0 || file[2]!=3 || file[3]!=243)
     throw new Exception("Expected an Amiga Hunk executable.");
   if(!System.Text.RegularExpressions.Regex.IsMatch(name,@"^[A-Za-z0-9_][A-Za-z0-9_.-]{0,29}$"))
     throw new Exception("Use a simple Amiga filename, 1 to 30 characters.");
   int count=(file.Length+487)/488, lists=(count+71)/72;
   if(count+lists>1756)throw new Exception("Program exceeds one OFS floppy.");
   List<int> blocks=new List<int>();
   for(int i=2;i<1760;i++)if(i!=880 && i!=881)blocks.Add(i);
   int root=880*512,map=881*512;
   W(0,0x444f5300);W(8,880);
   W(root,2);W(root+12,72);W(root+312,-1);W(root+316,881);
   W(root+420,1);W(root+472,1);W(root+484,1);
   Name(root,"Programs");W(root+508,1);
   int hash=name.Length;
   foreach(char c in name.ToUpperInvariant())hash=(hash*13+c)&2047;
   W(root+24+4*(hash%72),blocks[0]);Check(root,20);
   for(int i=0;i<lists;i++){
     int h=512*blocks[i],n=Math.Min(72,count-i*72);
     W(h,i==0?2:16);W(h+4,blocks[i]);W(h+8,n);
     if(i==0){W(h+16,blocks[lists]);W(h+324,file.Length);W(h+420,1);Name(h,name);}
     W(h+500,i==0?880:blocks[0]);W(h+508,-3);
     if(i+1<lists)W(h+504,blocks[i+1]);
     for(int j=0;j<n;j++){
       int k=i*72+j,b=blocks[lists+k],a=b*512,len=Math.Min(488,file.Length-488*k);
       W(h+308-4*j,b);
       W(a,8);W(a+4,blocks[0]);W(a+8,k+1);W(a+12,len);
       if(k+1<count)W(a+16,blocks[lists+k+1]);
       Buffer.BlockCopy(file,k*488,d,a+24,len);Check(a,20);
     }
     Check(h,20);
   }
   for(int i=lists+count;i<blocks.Count;i++){
     int bit=blocks[i]-2,a=map+4+4*(bit/32);
     W(a,R(a)|(1<<(bit%32)));
   }
   Check(map,0);
 }
 static void Import(string path,string target){
   using(BinaryReader r=new BinaryReader(File.OpenRead(path))){
     if(r.ReadUInt32()!=0x46464952)throw new Exception("Expected RIFF");
     r.ReadUInt32();
     if(r.ReadUInt32()!=0x45564157)throw new Exception("Expected WAVE");
     int channels=0,rate=0;
     while(r.BaseStream.Position+8<=r.BaseStream.Length){
       uint id=r.ReadUInt32();int n=r.ReadInt32();
       long end=r.BaseStream.Position+n+(n&1);
       if(n<0 || end>r.BaseStream.Length+1)throw new Exception("Truncated WAV");
       if(id==0x20746d66){
         int fmt=r.ReadUInt16();channels=r.ReadUInt16();rate=r.ReadInt32();
         r.ReadUInt32();r.ReadUInt16();int bits=r.ReadUInt16();
         if(fmt!=1 || bits!=16 || channels<1 || channels>2 || rate<6000 || rate>192000)
           throw new Exception("Use PCM16 mono or stereo, 6 to 192 kHz");
       }
       if(id==0x61746164 && rate>0){
         int frames=n/(channels*2);
         if(frames<8*rate)throw new Exception("Supply at least eight seconds");
         byte[] result=new byte[48000];int index=0;
         for(int j=0;j<result.Length;j++){
           int next=(int)((long)(j+1)*rate/6000),count=(next-index)*channels;
           long sum=0;
           for(int k=0;k<count;k++)sum+=r.ReadInt16();
           result[j]=unchecked((byte)(sum/count/256));
           index=next;
         }
         File.WriteAllBytes(target,result);Console.WriteLine("Imported eight seconds");return;
       }
       r.BaseStream.Position=end;
     }
     throw new Exception("Missing audio samples");
   }
 }
 static int Main(string[] a){
   try {
     if(a[0]=="import"){Import(a[1],a[2]);return 0;}
     byte[] f=File.ReadAllBytes(a[1]);
     if(a[0]=="raw")Raw(f,a[3]);
     else if(a[0]=="dos"){
       string name=Path.GetFileName(a[1]);
       Ofs(f,name);
       string dir=Path.Combine(Path.GetDirectoryName(Path.GetFullPath(a[2])),"CLI","S");
       Directory.CreateDirectory(dir);
       File.WriteAllText(Path.Combine(dir,"Startup-Sequence"),"DF1:"+name+"\n",Encoding.ASCII);
     }
     else throw new Exception("Choose raw or dos.");
     File.WriteAllBytes(a[2],d);
     Console.WriteLine("{0} bytes -> {1} (880 KiB)",f.Length,a[2]);
     return 0;
   }catch(Exception ex){Console.Error.WriteLine(ex.Message);return 1;}
 }
}

