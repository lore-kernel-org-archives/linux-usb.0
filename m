Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630459;
	b=ueuLpUPwueDU0aOPzW79K/F7RARz/lhrfyuK8mfE7QBAjomQv+NX1I1oLRqfCSKpY2WF
	 YTckpiESEcmpGdzTM2OtI3RPLGrCWRlZsHOhETSQdWrC6LhY1ftBugCanwJxhmH7Hffpe
	 r0wmjhR+FT9B3k2BXGWsEkpFfUImlWvCRKvEoqVmh/RIfNQiHNBSLZCM6s9W1v9lWd0yu
	 Hv8FdIZeeUqH6oDovAkf3PaYtKcOUtu0N8tVL7WYS4+chj/rFkjI7bc7L4R7tvucwqF06
	 1ondlsgDYERZVxkIwgY88KFG/WZhLOqtnWJzlqdHFoiIOkAVnU14eLLSTaCaemDe2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630459;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=v91a1Px4AIs/q/Eq5da+5LkQoU/YivJiThA375pS2Qc=;
	b=0+fJyNa2HPTsqZqD/MllfQ6hX7nrGPpwNnefAus5QIAWbv7cM6riG4QVc7x+fndqb6m7
	 yogG1ViNZO6/OaV9ggQAxu3KqXuh1X7lfBaUjq1UFVL6HhEdXHTkgALwj3pqmfMYgFUVZ
	 /p4KlG5KeU5OBT3kqJPV329OPi/2Ox4HomMpy6D15k5cIkiyK4VKv/aalFSyIzMC+n8gI
	 6Y8N9RhjhTM/yiOhVE3G+Z2vU9oyNpQ7vHNUBsMbROSvY0heBZPSbkWOIV1TtegW4XH3h
	 2d7zpytCuBMSf+oJTpC21b74bNsn/FNDDP+w83ayq+Xgl81i05y4OTjbwR95YA9TT4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sIWXn15y;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328F9606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 08:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=sIWXn15y
DKIM2-Signature:  i=1; m=1; t=1796630456;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:mfIyTlwBa9kdXCxx0B225J7lZvPD
   PyVGYcOCLbr22TFJD3jjRFZLpAvHlHE2xT90ZC12DXWjTuNPONtX2Ae6rVBWvJ9/Y0JsQKgv0a6
   lJyu+D3lVdMycHXZs/2g7DxGxZac+Q9KaLhZbBmrZjynuiiZZnJ+ysS/RdVWedYhbjc4lJLrgXz
   md/A0xIEuagpIDpRGxs34jcCQqIawgAyjp2NMnAZ7QCh+1p2UOlB0B2SGDoY1kGAiYwzPJyrA7l
   DtNy9lvm8FoZERPHmNckAvwwDpcOiFwItoPbc6LTmNM8EjgU6J/w3Sq/rJp1gpN3AiivWEfcPx6
   oEv4feWqXxJ8Kw==;
Message-Instance:  m=1;
 h=sha256:
   no1Woy6zA5ki2jZ2rEXxbvFBj8Hh3RO68g6TPEN8pdg=:
   v91a1Px4AIs/q/Eq5da+5LkQoU/YivJiThA375pS2Qc=,
  sha512:
   9CJTs+GY/0ajPGPt1FFbdUYov6Il7+olc5yYhOgqKmIULvleJOR5BbAVYNuxqwvR8gvnRuxP34N5v8NmsLcOvw==:
   EXc22SNMa9bRwjHkYdkHAhXl/0eIHWNwK5fK9AINyPa+CBOEuMf9qijAeeOtCA0Fo3Zp/0+dGT6vwXGTVkNoiQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796630450; x=1797235250; i=aloebbert@gmx.de;
	bh=v91a1Px4AIs/q/Eq5da+5LkQoU/YivJiThA375pS2Qc=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=sIWXn15y6JorAs/JudjgW+gIjuacQIXWmLRcKnk2riIvlYXqjyxT6gnUe/xgFwR4
	 BL+ZLoqyocOSWnRs9p0wGP6x+RW36z2Zs48+056BdrjGGW709R/k84zsPCgUG2W2S
	 sYihEpcxtHcD5c289MiPXPJK5sScN5JdbKdDC6+T8VxDboVc9t20tx8ll5gIaiLKH
	 iE24GKxvPz8cQeR2GsSplQYSy22wL71jo4NwxTYXW4MetaSPjXjfZcLfxzPapUS63
	 zAYuCIOk8hjeSMOUK2xNleyyQDIQ4d5Wa9jJC+7aLnDSMcbCQapd5ze1FS55+EBZ8
	 32lUWwZdKcLcTaA3Ig==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M26vB-1xcxYp1V2P-006vau; Mon, 07
 Dec 2026 09:00:50 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mario Limonciello <superm1@kernel.org>, linux-usb@vger.kernel.org
Subject:
 Re: [REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel after
 resume on Ryzen 8700G (7.4-rc4)
Date: Mon, 07 Dec 2026 09:00:48 +0100
Message-ID: <cwxUul9-QyWbapALEU1JKw@gmx.de>
In-Reply-To: <20261207065112.GK953667@black.igk.intel.com>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <20261207064500.GI953667@black.igk.intel.com>
 <20261207065112.GK953667@black.igk.intel.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:ho2+t9mG9OrHajGMRHNuTKL5Zcmu94SIyZ7wEE/3fNeEVRptyGf
 wi9GZs4GvMFmO+v14rOIa9XgXKxG6eOjEgjC142jxpZjgnlnI2OwRR1yY/EakYM4EeZ2K+Q
 wJsfihUi2M8RKB7qxt7cVuPxv2F7hnliVR+xLCqefLv2qSlrsxxgI8FC/cmL8nw4+UW+dBe
 LiHRQ5cY7/8lUdB0kQRdQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:sTjhWvT/YUo=;LT8FEXR3hTo8U0XLcI0EQ6vQnlt
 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
 +JRbwyncEBYPTUUZ2oHL25jh

Hi Mika,

On Monday, 7. December 2026 07:51:12 CET Mika Westerberg wrote:
> On Mon, Dec 07, 2026 at 07:45:00AM +0100, Mika Westerberg wrote:
> > Yes, I checked your dmesg and at least from TB/USB4 perspective the
> > tunnels
> > are up and working and it can see GFX reading DPRX caps.
> >=20
> > So I think this patch is fine to go out. We are in -rc6 so I think we =
can
> > make this one still for v7.5, let's see. I'll send it out this week.
>=20
> I CC'd you another ASM thread where the problem went away with FW upgrad=
e.
> Can you please check if you have FW upgrade available and if yes, if it
> solves the issue.

thanks for the info. That other thread exactly describes my issue.

ASM4242 FW upgrade would be part of the BIOS update, I assume. According t=
o
https://www.gigabyte.com/Motherboard/X870-AORUS-ELITE-WIFI7-ICE-rev-10-11/
support#Support-Bios

latest BIOS F13e as of Oct 18, 2026 is already installed here because my h=
ope=20
was that it might fix the issue, which it did not. I also tried many=20
combinations of BIOS settings without success before starting this thread.

Current ASM4242 version here seems a older as mentioned in the other threa=
d:
$ cat /sys/bus/thunderbolt/devices/0-0/device_name=20
ASM4242
$ cat /sys/bus/thunderbolt/devices/0-0/nvm_version=20
200011.240521

I am not aware of a possibility to update ASM4242 independently of the MoB=
o=20
BIOS. Updating from unofficial sources introduces the risk to brick the bo=
ard.

BR, Achim



