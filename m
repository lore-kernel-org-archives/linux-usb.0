Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798737902;
	b=wbZOh9YDNUHM2bf3bGQ0EzdSs0uoDTvPx7krl1cmFlUZ2OmBdHDK53WYEGHFcaYjeazg
	 IIVIqPbwxYYBge7NF1gt6GupPD2J47dX6fF/epKblAtUvwFiEgs4NcMT55zkwKppmKcRG
	 1VbG5I2WniFvzz/gNGP8f5RHkPuYKxecG8uiUZWCxltgzLm4GQkvOyBXKpA3KKV3V7gqR
	 F/uJ/248U57qpzX4kOeVme8Hw+KxiD0i/+dUjwRC2VKKv+Ngu7qgVNtpMTSTtIY22/3iu
	 smuusMLKRckfot4TqPVHiTrYGVpduL7Qc9eVGNybbRQVeNz9VM+n4h6uTQ0jipaHJDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798737902;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=eGQEVk+BN0nJxWfo88iQTWQwWFviUQrzo+Mj069XYEA=;
	b=Ynag5Jl774aSsHWqx9V102EeC1iXQ6ndX2N2J8cdAdJGcUst721t0Mv30VCPQxnQNzuP
	 8IAK2soQxzKA2gIXQteKkTnIhVyi0dV9JzYeNi0Vp+FkaUqWGyhuhgyBNoRY5Y6DYEvQO
	 Gqj72muhiYUP6RNk0AKjCTI+Lip+T+ohLo1LdHF/MALtclldLvDAy3UFtn4qzdCO1v8ty
	 ed9kOp14tr3Jh+tpTZl1rcJp1O+g23sSridByxiXMoJ/i2mh1Qr3pfmpC+Jhc+410dlZ8
	 +zlePCIa0MKTp/KzYT21Pu1VhQl0Bu0qIgtsgXf1NwkxfM7mmhI86Ml1iKychL5Fh3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=mI9W57SD;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD1C606A683
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 17:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD1C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=mI9W57SD
DKIM2-Signature:  i=1; m=1; t=1798737899;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:DVgXsux42HlUjb6D4Nzhe8XZeyzT
   rKbaVGXH/VM/oKIZVhoTom1ZVsBLmbrdB9dkMcAkcm4Fj44PEsQef17h0oq9bs5Okvb0RRPtnUs
   vik9ePyvXhrwTpkoKGiWndlsSnCWp6z+T4SU6BYJtzaR8cQXnorrk+zHM/Axwbgb7p6dHVoTZJC
   1q1SgYNNeYkNAxCYoBNmfBkrzBGfzTFQXWujuVOsBhfHsUT//UHA6yOpd4h5jWYLFGAjzkkC7UK
   klla5BqZE9UANWftVpY2jjL9iUQTtFNCm51HBLN8Cvad02d3q+vdhNTX/ba+sYW+fby672FEo0p
   NqOKuiutvxDEXg==;
Message-Instance:  m=1;
 h=sha256:
   a6itY4H4CjKqk6matUIq1ugGQWlOfpGywxGEaDIWPRU=:
   WHb9KPBdIZDJ8Cg/WCO5kqvQbKgUDSETeaQvYIDjxZs=,
  sha512:
   eCPFHkh9gTPdE3gvVXvsCrCPTHBc8nTBxdsQzqkdZAtEEKxQipmNxEbH28Ju4IPARcvv3OoE0z1Yk1YpN2XhWg==:
   IkAXNoP6kzJmK1LwZBkf9ubGGTxgYLeaxSbHEHJrQZbLqVUJLXd0c+qkRavTwC6ieGBn1q7jOw20MPjIPo1NaA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798737895; x=1799342695; i=aloebbert@gmx.de;
	bh=eGQEVk+BN0nJxWfo88iQTWQwWFviUQrzo+Mj069XYEA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=mI9W57SD3M+wmD5pgIURnret1U4LyVM2qNCCxdvWnXRpuPHtdz8YqlX+DzXEwPuE
	 MSNIxOlmYsMyJvFZvN9kK9B7lJT0U047hvCzWu35Mxvb3F0PiGksh31tHpO6AhVr2
	 8uUyDv6nnvSL8kmurWa6MMpk5W0eaUxQEtOvqgydKvIC3zF1JHpaqlMVyChI3jO6M
	 P9mTUmpbhsNhIuorase5zocqD3JbEDIzmVFNFJkmJWAAoAHnRw6CQRMWS34ZTdk2E
	 7KAXrISTtAPEhb08PyOH9G2a9msybY7oKIxAS8QmQnwFfoqwdUX9DmBDIjoD7ruCr
	 wvfZCnQrJRKkE/GwzQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MLiCu-1y0zGo3ou0-00LACj; Thu, 31
 Dec 2026 18:24:54 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Mario Limonciello <superm1@kernel.org>
Cc: linux-usb@vger.kernel.org
Subject:
 Re: [SOLVED/REGRESSION/BUG] thunderbolt: ASM4242 fails to restore DP tunnel
 after resume on Ryzen 8700G (7.4-rc4)
Date: Thu, 31 Dec 2026 18:17:23 +0100
Message-ID: <rLqUbUDZQb6FZbpx07mcUg@gmx.de>
In-Reply-To: <af806c22-c61f-45e0-b89e-bae89549f627@kernel.org>
References:
 <UCVQtIkrSxeOKGOgiChTpA@gmx.de> <20261207124755.GP953667@black.igk.intel.com>
 <af806c22-c61f-45e0-b89e-bae89549f627@kernel.org>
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
X-Provags-ID: V03:K1:euGq8h1HrM+FnXm3HfqAlM24sIg7TTDr3N7CGsgTJPA6C8TuWjD
 h4+LAOe1rDNSOFQvAlZi/IIqk5vpQxleDNrOp0ZAhQjJFfFlpin6UOTg1FjOsqgpk7gukFv
 Al7FweYpUscpI3WRHcI17oqBfh57cr064KfOFXZsfdruzfDPJavgN+JvZdPM7p+eFkYtCtS
 wfhNWTXklFmMVzbvN5+5A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:FJ6yC8oJAKg=;9ASe4PHY64nAF8NrKdDz/bWSfyZ
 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
 h8pktTZi3JVoIaW

Hi,

On Monday, 7 December 2026 18:29:33 CET Mario Limonciello wrote:
> On 12/7/26 06:47, Mika Westerberg wrote:
> > Hi,
> >=20
> > On Mon, Dec 07, 2026 at 09:00:48AM +0100, Achim L=C3=B6bbert wrote:
> >> Hi Mika,
> >>=20
> >> On Monday, 7. December 2026 07:51:12 CET Mika Westerberg wrote:
> >>> On Mon, Dec 07, 2026 at 07:45:00AM +0100, Mika Westerberg wrote:
> >>>> Yes, I checked your dmesg and at least from TB/USB4 perspective the
> >>>> tunnels
> >>>> are up and working and it can see GFX reading DPRX caps.
> >>>>=20
> >>>> So I think this patch is fine to go out. We are in -rc6 so I think we
> >>>> can
> >>>> make this one still for v7.5, let's see. I'll send it out this week.
> >>>=20
> >>> I CC'd you another ASM thread where the problem went away with FW
> >>> upgrade.
> >>> Can you please check if you have FW upgrade available and if yes, if =
it
> >>> solves the issue.
> >>=20
> >> thanks for the info. That other thread exactly describes my issue.
> >>=20
> >> ASM4242 FW upgrade would be part of the BIOS update, I assume. Accordi=
ng
> >> to
> >> https://www.gigabyte.com/Motherboard/X870-AORUS-ELITE-WIFI7-ICE-rev-10=
=2D11
> >> /
> >> support#Support-Bios
> >>=20
> >> latest BIOS F13e as of Oct 18, 2026 is already installed here because =
my
> >> hope was that it might fix the issue, which it did not. I also tried
> >> many combinations of BIOS settings without success before starting this
> >> thread.
> >>=20
> >> Current ASM4242 version here seems a older as mentioned in the other
> >> thread: $ cat /sys/bus/thunderbolt/devices/0-0/device_name
> >> ASM4242
> >> $ cat /sys/bus/thunderbolt/devices/0-0/nvm_version
> >> 200011.240521
> >>=20
> >> I am not aware of a possibility to update ASM4242 independently of the
> >> MoBo
> >> BIOS. Updating from unofficial sources introduces the risk to brick the
> >> board.>=20
> > Right, I don't recommend that either.
> >=20
> > Sometimes it takes some time for the OEM to take the update to their BI=
OS
> > image, sometimes the don't do it at all. If the latter happens then we =
do
> > not have much of a choise except add the hack^Hchange to the kernel. I
> > tried it on my side on Intel and that worked fine so there should be no
> > bad
> > side-effects.
>=20
> Given we don't have support for natively applying the NVM update in the
> kernel on ASMedia like we do for Intel, I would say it's generally going
> to be pretty painful for this update to go out.  IE BIOS is the only
> method to update.

After receiving an ASM4242 efi shell based firmware update to 200011.251223=
 from=20
GigaByte eSupport I can confirm that the issue is fixed and my monitor wake=
s up=20
after suspend/resume within ~6 seconds very reliably. Both with and without=
=20
drm master, and the rebind after resume is no longer needed at all.

> IE if there is production hardware with this problem and the vendor
> doesn't actively provide BIOS updates I think we need to take the change.
>=20
> At least the change itself looks uncontroversial.

Well, IIRC, the change was perfect for console only (w/o drm master), but w=
ith=20
KDE plasma/Wayland  the rebind was still necessary to prevent the black scr=
een=20
after resume. Maybe I forgot to mention that previously, and/or I did not t=
est=20
all possible combinations at the time.

Whether the change should be added to help production hw with outdated fw i=
s a=20
good question, but not up to me to decide.

Many thanks and happy new year,
Achim


