param(
    [string]$OutputPath = (Join-Path $PSScriptRoot '../public/integrations/novora-ndns-vercel-feature-1920x1080.png')
)

$ErrorActionPreference = 'Stop'

# Windows / System.Drawing. Uses the existing Novora logo; no external assets.
# Illustration of the integration workflow, not a screenshot of the product UI.
Add-Type -AssemblyName System.Drawing
Add-Type -TypeDefinition @"
using System;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Drawing.Text;

public static class NovoraVercelFeature {
    static Color C(string hex) { return ColorTranslator.FromHtml(hex); }
    static SolidBrush B(string hex) { return new SolidBrush(C(hex)); }
    static GraphicsPath Shape(float x, float y, float w, float h, float r) {
        var p = new GraphicsPath(); float d = 2*r;
        p.AddArc(x,y,d,d,180,90); p.AddArc(x+w-d,y,d,d,270,90);
        p.AddArc(x+w-d,y+h-d,d,d,0,90); p.AddArc(x,y+h-d,d,d,90,90);
        p.CloseFigure(); return p;
    }
    static void Box(Graphics g, float x,float y,float w,float h,float r,string fill,string stroke=null) {
        using(var p=Shape(x,y,w,h,r)) {
            using(var b=B(fill)) g.FillPath(b,p);
            if(stroke!=null) using(var pen=new Pen(C(stroke),1.5f)) g.DrawPath(pen,p);
        }
    }
    static void T(Graphics g,string text,float x,float y,float size,string color,bool bold=false) {
        using(var font=new Font(bold?"Segoe UI Semibold":"Segoe UI",size,FontStyle.Regular,GraphicsUnit.Pixel))
        using(var b=B(color))
        using(var f=(StringFormat)StringFormat.GenericTypographic.Clone()) {
            f.FormatFlags |= StringFormatFlags.NoWrap;
            g.DrawString(text,font,b,new PointF(x,y),f);
        }
    }
    static void Line(Graphics g,float x1,float y1,float x2,float y2,string color,float width=2) {
        using(var p=new Pen(C(color),width)) {p.StartCap=LineCap.Round;p.EndCap=LineCap.Round;g.DrawLine(p,x1,y1,x2,y2);}
    }
    static void Dot(Graphics g,float x,float y,float r,string color) {
        using(var b=B(color)) g.FillEllipse(b,x-r,y-r,r*2,r*2);
    }
    static void Check(Graphics g,float x,float y,string color) {
        using(var p=new Pen(C(color),3)) {
            p.StartCap=LineCap.Round;p.EndCap=LineCap.Round;p.LineJoin=LineJoin.Round;
            g.DrawLines(p,new[]{new PointF(x,y+5),new PointF(x+6,y+11),new PointF(x+17,y)});
        }
    }
    static void Globe(Graphics g,float x,float y) {
        using(var p=new Pen(C("#43D3C6"),2.4f)) {
            g.DrawEllipse(p,x,y,28,28);g.DrawEllipse(p,x+8,y,12,28);g.DrawLine(p,x,y+14,x+28,y+14);
        }
    }
    static void Bars(Graphics g,float x,float y) {
        Line(g,x,y+26,x,y+16,"#43D3C6",4);
        Line(g,x+10,y+26,x+10,y+7,"#43D3C6",4);
        Line(g,x+20,y+26,x+20,y,"#43D3C6",4);
    }
    public static void Render(string logoPath,string outputPath) {
        const string cream="#F6F4EC", muted="#A9B6C9", cyan="#43D3C6";
        using(var big=new Bitmap(3840,2160,PixelFormat.Format24bppRgb))
        using(var g=Graphics.FromImage(big))
        using(var logo=Image.FromFile(logoPath)) {
            g.Clear(C("#101827"));g.ScaleTransform(2,2);
            g.SmoothingMode=SmoothingMode.AntiAlias;g.InterpolationMode=InterpolationMode.HighQualityBicubic;
            g.PixelOffsetMode=PixelOffsetMode.HighQuality;g.TextRenderingHint=TextRenderingHint.AntiAliasGridFit;

            // Identity and a quiet publication label.
            g.DrawImage(logo,96,69,76,76);
            T(g,"Novora NDNS",192,80,36,cream,true);
            T(g,"SCHOOL DEPLOYMENT CONNECTIVITY",194,125,15,muted);
            Box(g,1484,86,340,52,26,"#192536","#304156");
            using(var white=B(cream)) g.FillPolygon(white,new[]{new PointF(1512,121),new PointF(1523,102),new PointF(1534,121)});
            T(g,"VERCEL INTEGRATION",1552,100,18,cream,true);

            // Editorial title, not a fabricated user interface.
            T(g,"Your Novora.",96,248,104,cream,true);
            T(g,"Connected",96,365,104,cyan,true);
            T(g,"to Vercel.",96,482,104,cream,true);
            T(g,"Project binding, managed domains,",101,651,31,muted);
            T(g,"and deployment visibility for schools.",101,696,31,muted);
            Line(g,104,799,144,799,cyan,3);
            T(g,"Start in Novora settings",161,780,26,cream);

            // Architecture illustration: authorize, bind, then inspect.
            Box(g,1008,245,816,586,32,"#172233","#304156");
            T(g,"THE INTEGRATION WORKFLOW",1056,282,18,muted,true);
            Box(g,1056,343,286,142,20,"#101827","#304156");
            g.DrawImage(logo,1078,368,64,64);
            T(g,"Novora",1160,372,31,cream,true);
            T(g,"School instance",1162,417,19,muted);
            Box(g,1490,343,286,142,20,"#101827","#304156");
            using(var white=B(cream)) g.FillPolygon(white,new[]{new PointF(1516,423),new PointF(1542,378),new PointF(1568,423)});
            T(g,"Vercel",1586,372,31,cream,true);
            T(g,"Your account",1588,417,19,muted);
            Line(g,1358,410,1471,410,cyan,3);
            Line(g,1462,402,1471,410,cyan,3);Line(g,1462,418,1471,410,cyan,3);
            T(g,"OAuth",1382,375,17,muted);
            Line(g,1634,485,1634,516,"#496177",2);
            Line(g,1634,516,1416,516,"#496177",2);
            Line(g,1416,516,1416,543,"#496177",2);
            Box(g,1056,543,720,96,18,"#203C43","#3A777A");
            Check(g,1081,576,cyan);
            T(g,"Selected Vercel Project",1122,558,29,cream,true);
            T(g,"Only the projects you authorize",1124,601,19,"#B7D7D5");
            Line(g,1416,639,1416,658,"#496177",2);
            Line(g,1230,658,1600,658,"#496177",2);
            Line(g,1230,658,1230,679,"#496177",2);
            Line(g,1600,658,1600,679,"#496177",2);
            Box(g,1056,679,350,110,18,"#101827","#304156");
            Box(g,1426,679,350,110,18,"#101827","#304156");
            Globe(g,1080,700);T(g,"Domains",1124,695,27,cream,true);
            T(g,"Attach & verify domains",1080,746,20,muted);
            Bars(g,1452,702);T(g,"Deployments",1493,695,27,cream,true);
            T(g,"Status & build events",1450,746,20,muted);

            // Three reader-sized capabilities at thumbnail scale.
            Line(g,96,903,1824,903,"#304156",1.5f);
            T(g,"01",100,941,23,cyan,true);T(g,"Authorize access",154,935,28,cream,true);
            T(g,"02",692,941,23,cyan,true);T(g,"Bind your project",746,935,28,cream,true);
            T(g,"03",1284,941,23,cyan,true);T(g,"View domains & deployments",1338,935,28,cream,true);
            T(g,"A Novora integration for Vercel",100,1010,19,muted);

            using(var final=new Bitmap(1920,1080,PixelFormat.Format24bppRgb))
            using(var fg=Graphics.FromImage(final)) {
                fg.InterpolationMode=InterpolationMode.HighQualityBicubic;
                fg.PixelOffsetMode=PixelOffsetMode.HighQuality;
                fg.DrawImage(big,0,0,1920,1080);
                final.Save(outputPath,ImageFormat.Png);
            }
        }
    }
}
"@ -ReferencedAssemblies System.Drawing.Common,System.Drawing.Primitives,System.Private.Windows.Core,System.Private.Windows.GdiPlus
$fullOutput = [System.IO.Path]::GetFullPath($OutputPath)
$null = New-Item -ItemType Directory -Force -Path (Split-Path $fullOutput)
$logo = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../public/icon-192.png'))
[NovoraVercelFeature]::Render($logo, $fullOutput)
Write-Output $fullOutput
