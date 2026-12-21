Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895282;
	b=iGS5cWOdTpOwwKTSsl5g+bZd3a7+kFU9wJZuf0ReG9UeL1UtKo5/IBpPQO3eUECDi2nK
	 VAHDPG2oPlg920dbmJlaLyQuTxCAM6FeyVCHIYJcSpqZoZ0UHuWvcbRR7aRNnzsDLr1D/
	 sYlVz1Rqy+z3ayDiHKwmBKPltBS5q/z/DkduNzimzzCzjNwnB+NEJ6rMyFU2hh76Kh2A+
	 sKttzaqRq/A0Zdn1Rkj1D+7TBPXDZzRLgkO1SKgiwS5B7byb2zWfUl9Rafd8o7UFVNCV1
	 vAw8eT7Q4BC7rGkV5zZ4z/46fGqcXYAyL69qp9EhiZoo8DrqvQfvESXxd0WJ+CY0E1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZI3AcTcI+TdHadW3p+2g1EMe1NC88yPFBSGimjauP4A=;
	b=1yykdANP6KGPixKgwG1vzE8cpYavPDkZ1VZKTau1jjHYIkG+2ClPr6JFEjHbQEiPoPy3
	 evKEZsdx76TwauDjz7gVE5mJqFrQcXN3ZJmWlhrCM6YY6ygHFW5b1vkH6M690tBywV9ab
	 dudpcl34XtmE0NAtCBcv2qEF/VoyvUnhUDEaxbaTCizDqj+x2Yh2NYyIRsGdAA8yijW5M
	 mIgYLE3Ain7p/LTjDcZ964Cy/pMzxvXue69N6AgMYsj8stPVhSK61lLIptnB+GCAm8B+3
	 GgxYJ6EjRbb0tLN+FsbSS7vBwbYpXjVEhwXCP2WSFtn2ipxdo7nquYd3YoYlvyeFFtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LozK0vWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA0B606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 23:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LozK0vWk
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c557c2960aeso19399466b.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:21:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797895280; cv=none;
        d=google.com; s=arc-20260327;
        b=i5MPTKiXBsqDyWyCBB095owus+Dwoc8G5amzBY/K6r3zrl+gQUfEM3SWWssTCuHgYD
         ayKP/CE2QOUaQryq74AtRI4RfJUrT3eSJGeNz2tvqrnj+/wNgwu0/hSsSDcAjGTBBkoK
         3/nFeXj5cJD42tMmYYu1bRCdrnx3L6X9BRSCoLahjcXeVzPhL08bwhjWOL3bUXpDN2g8
         hRi6JmG3NIgmSSCQukmjB1JN3x2irA1oOgU5/r8GQd1AVkRlzub4IKKvuvYf0jkJWThL
         0F9TlGR70RLSS8VOeNENEP0I8tt27YVQDQX4LzZWtBKj4UQV+lb9O4MVKK3DFCFvw7cz
         nEEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZI3AcTcI+TdHadW3p+2g1EMe1NC88yPFBSGimjauP4A=;
        fh=rLawqd6qxSN0LMefjJLOJbJOoUGjt1dNvH8gKK4Ksk4=;
        b=T9F2ftMWahLJjWg7pDbmRAYy93Rc8LzYX8E9gPdnJClK2vN1gnFuWQT3kSMoOwNvhG
         rnkjQI9DReFGG+HPcjGZ/i1OuEgdlj/PqB5TJcr+pLiStbgpUIG06O+arZRCiWmv9H5G
         BNBM/er2QYq1aWTbS6LDgabsmezz9zxhTK4PgngatroWMj4d175lCUIA7U3TMCIai0Fc
         A8ZW4zagG8Si5kaCpT1Y4DG6zYku0k653yar/wrlvDCOo33YZtwuQF5jGqVt1QaSUcDi
         FmwvAZZlCXkuDM0RixTdnT2YCnPUZWnP35W8PRscQIbcMlCCmM/DX+ARrbheABJRbPpq
         Pujg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895280; x=1798500080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZI3AcTcI+TdHadW3p+2g1EMe1NC88yPFBSGimjauP4A=;
        b=LozK0vWkzV4J58S3q0ddElC9zM/ibJi8pr/S/vvFhdx9Y7yv2dNxG5Bnhpc7eCncbK
         RcultvwzXTvBbWvOR3l/gw+nQ9D7LvZ6aSk6nQv7F14FYWQeLKQAlxqywJcEwRf2pItA
         Ql86+zJazfBtpCARkp59OoRje1uO9GVuNipE5nGZoRS/5kZh7DjKEtkzNPHe+TOn5LvG
         cDZdY4JBJwNk0s29qxR1vjTTZaVOGLPU/FuXSWJogFk0II/rnRwjaZL31DmySAetO9XQ
         xopb5dxYdtKbLKKGc4up6ELXnc4fPI1vbxPNmyMQPXX5pwIxirIAa0tKx56kEyTIwVwh
         lVlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895280; x=1798500080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZI3AcTcI+TdHadW3p+2g1EMe1NC88yPFBSGimjauP4A=;
        b=DSA6Yrg338hy/AfakuIkWRKv7uD4h08CS25/x/3Pn9d3XwFdlp6HRfoDNPe7TdVHgu
         hAhfLJYGxOQLpCs0NuOvCtp2frfWwcGLpIK8yKvVANtfoXqcSaUURCbaHHLxtKgH7lKo
         FbkRQLIn/FfW7/6uvtDOrfQubkScezThJvuv1jTJwl/ppf/LGOZSyolP9UYeTINVQL2V
         NunA7Xmndh0h3nf2RK9XgHSd9erfBNn6Rt9txtufa1UzfdEbT8tz/3Q3x2/8aePrG6qw
         aH8HZ99ehOG8Q649pROVByeQWrh4rhf3S/GICdP6LVig4S5LUL56JTgoFrS7j8eI7ken
         T99A==
X-Forwarded-Encrypted: i=1; AL+hErEgM3omZRECdCHNO46gKgHOKNaDuj3gY0F56j8KzvPo5phCn2TL//Y60e7WK8kUJEpE/BxJGFZIPJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJcmIgdrfgUuOXknLK/w6l9coxTVvhK92xd9ZpJ2ET6Wsz7HNB
	bURiQhqzNPzd5MTUSvUxfz8h/p1c2YEAPYo1Kh4wDw8spHQEcNdQ7vybz2BapWj4TQ2bq2QgaIA
	flfXZAIhVek9KJGlsA4GCsL2RTTui6GzB6rgp+xA=
X-Gm-Gg: AZFdTZdnRt3zHw39UGf07kW8oR/HSTYvxZgmanTD3Gqwj9JeVo8A4ze8RFjNQjWANkk
	I0E4nIsJUPOxWE+Rvlp5u/D7JNKRUsYeCVzaVDNQY9aJhIAADDNxcuVq5/cSYVUOWF92/1cZKnA
	ox/nAH/FEiWq9TmU+Ua86zptdLjJvDE6yo8bBIzNMzzy/s4aCFBsPgKK2zXDHs28N/wfQzNb56r
	YligXniwI9WjhePIXWWIK4ZRUy9ww+4ivSK6Q6m7Pnia8gdA3JsZzk6GVTqg0EaObgLFjJ2IJt+
	KPu4ss4JFR2Skq5kvZ3JYkU7si95ANK5jTjWRQOJCFgAw6NnE8bvKaNIMHP9leM6R6o9QnFtzEw
	bza++TafU69KiFluTJmN3suJv7AASycVEexvLCf+6Q6NI0pAhux7aSu+fkuFSM6D9QjltFTFH9n
	bnQOLIwnOP7jOWXJmPJZDYyX0QDO5yk7GANPz2SQxCMhFajPc8
X-Received: by 2002:a17:907:7baa:b0:c56:4f24:7459 with SMTP id
 a640c23a62f3a-c59ea80ec90mr1824866b.25.1797895280221; Mon, 21 Dec 2026
 15:21:20 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217135535.GA2780@qnap.lan> <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com> <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com> <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com> <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com> <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com>
In-Reply-To: <20261221152439.GE167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Tue, 22 Dec 2026 08:21:05 +0900
X-Gm-Features: Aa3M54pDERuZWZMEBSy9hdk57cKlaaHLQ_AW5LBcQ8b40fgCoGzWLxVS_ytDDzo
Message-ID: <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> Did you unplug it?

No, nobody touched it.

> If you did not unplug it then can you try this again (no PCIe tunnel) and
> see if it reproduces?

It reproduces. Same setup (v7.4, nothing connected at boot, not authorized,
hands off): the unplug event came 10.027 s after the plug, and in
yesterday's log it is also 10.027 s. The trace shows no control traffic for
the 9.4 s before it, and about 2 s later the enclosure comes back as USB 2.=
0.

I think this is the enclosure and not the JHL9580: in November (kernel 7.0)
the same enclosure also dropped after 10 s on the AMD USB4 ports of these
boxes and on another AMD machine. With the PCIe tunnel it stayed connected.
We do not have a second USB4 device to compare.

> There is also difference since your hosts are both v2 and the device is v=
1
> so when you connect two hosts the link should be Gen4.

Good point, so we connected the two hosts with the enclosure's 40 Gb/s cabl=
e
to get a Gen 3 link (7.3.0-1004 with the 1000 ms delay patch, one run each)=
:

- Plugged after boot: unplug event 69-71 ms after the plug, link=3Dnone.
  LANE_ADP_CS_1 =3D 0x5c14001e on both sides, so it was Gen 3.
- Rebooted with the cable in: link up, 20 Gb/s x 2.
- Then a replug: unplug event 85-88 ms after the plug, link=3Dnone.

So between two hosts the early unplug happens with Gen 3 too. One differenc=
e:
with the 80 Gb/s cables a new plug event follows about 160 ms after the
unplug, and with the delay the link then comes up. On the Gen 3 link no new
plug event came, even though the retimer scan had not started yet, so the
delay does not help there.

Logs and trace:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/us=
b4-device-20261222
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ge=
n3-hosts-20261222

Is there anything else you would like us to capture for the host-to-host
case?

Thanks,

2026=E5=B9=B412=E6=9C=8822=E6=97=A5(=E7=81=AB) 0:24 Mika Westerberg <mika.w=
esterberg@linux.intel.com>:
>
> Hi,
>
> On Mon, Dec 21, 2026 at 11:56:19PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > Do you have TB/USB4 device that you could connect instead of host? If=
 yes
> > > could you try with that and see if there is similar unplug and take t=
he
> > > logs and traces?
> >
> > Yes, a USB4 SSD enclosure (ASMedia, 174c:2463). Same machine, rear port=
 0:1,
> > v7.4, booted with nothing connected.
> >
> > We did not see a similar unplug, neither on the first plug nor on a rep=
lug
> > (one run each). The retimer reads completed in about 0.2 s and nothing =
got
> > stuck. The link to this device is 20 Gb/s x 2.
> >
> > - First plug, device not authorized: it was unplugged 10 s after the pl=
ug and
> >   came back as USB 2.0.
>
> Did you unplug it? So this:
>
> [  198.014836] thunderbolt 0000:67:00.0: acking hot unplug event on 0:1
> [  198.014959] thunderbolt 0000:67:00.0: 0:1: switch unplugged
> [  198.015356] thunderbolt 0-1: device disconnected
>
> Or this came was unexpected too?
>
> PCIe tunnel is optional so once you plug device it should stay there even
> if there is nothing tunneled.
>
> If you did not unplug it then can you try this again (no PCIe tunnel) and
> see if it reproduces?
>
> There is also difference since your hosts are both v2 and the device is v=
1
> so when you connect two hosts the link should be Gen4.
