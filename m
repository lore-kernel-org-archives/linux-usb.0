Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855114;
	b=zkej9aRKx0npkeGU5SkoIMeYfy9/MwMVHEg5kqPQxntY0lrddvjiY4aeOr9hhWxYbZpi
	 9vc6yDcTIDmU2TL0U92ID6Wo4bBMMXsmZEwlD5V2H7cgHIxUFRaljdmBGf/zQuqTTPT8P
	 N935akmaKRhokyDDA6AMjACRGxnPuhn5GCwkcy1FOGG7uXk+P8bbet4KOka4AlKV2y/VD
	 nnOm45jd7IaEucPnlu5WNBA6n0/AraiapbN06TXB6omCm3OWRuI4wlecIhcgURshBWz7t
	 bKDWa1r0v3jpibjrzBKYmyIheVPpjxJl5TwK4VT5jom2esegOt3nom/Qqr5HpiMT5yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=clO7t5NqR4UQDvxvbCsnWZKCf/uaBMMd6Z3wzFnWme8=;
	b=cuz0TQfDFto6zsW7WDf0Fx31h8+IHmNZ7gzj0uqJrAmX9GLWv3ExO6Du+AHXwEPJJGfJ
	 pUv6wi0xjFhSohce2IjuQ/WDceVe0GHWm2g/ftPP1XUFhduspKhzeb//ahoOn4pCu7Lyc
	 YPJnKORKlX6LmSkQ+/63dh+ezLccb+uLb3JKcdF1hPXcvV2j3BzUu/0mFs50DPHX2dnyJ
	 vK94cqoJzMVOvlXK6F+0yrA5ZgQtP9qQ/CHp+49ahq3sQCjmArg1nYnUpFKjhsRTXRIKh
	 rboXJrLN3IQZmMXsxWFi41fM2YKOv/xdQ6VCgayvyw6b2m0e3nkSFm0ws62e742ppAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04cQp3Z4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9D9606A689
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 12:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9D9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04cQp3Z4
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c557c2960aeso309738966b.0
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 04:11:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855113; cv=none;
        d=google.com; s=arc-20260327;
        b=DvreILSXg/IMPw7ZqWVrmoOAFLLzk3TDakTN3khrrvM2monynMX6CC7ETxrvSDNSGX
         g1N/G3IM3XsBH3A8LETmWuWeiRL9WA/gg0sOriUDhhwbhbzWlOJrpFJKcXQG6w5dfP5a
         e/rHwt9pETc+9ZeSLJsl90uN750I/6LjdxfALY4ee1+3oXFP6aHzc0kpnv47MO3uCxW1
         OBHC03m4FxVaTA3gR7w6prN9oIxWhYAHektF1gELqLQxbxydYifGQN636yrWwX4rQK24
         6OmgWNej+kJQPavTEWkbYsj2w6GiI29KAcrIcKX/hCmVfY/Olyh1OLzoLkiBcKq0Kyus
         R32g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=clO7t5NqR4UQDvxvbCsnWZKCf/uaBMMd6Z3wzFnWme8=;
        fh=xNqZkXCvGEDvkX6XW8x31Lb+UjOwZeLhI/HcAbVX9aM=;
        b=px5S95LOs8+RQd3tzf2ThwXYbM48PGyA2jH2v8TZcLdEiAvFmMI2S5hNxxd7Y+z5HG
         f5oq+HSF1sNUneR7NcYKUdYXkUn27EA8p+WtK8OjNsaVeXfjrOMI80SPhTWFYVKrvMkO
         UsZCY/zejOpomuFAXXHdi/qHDpoxIJmGfXWijJxLCSGxpWEh816vg38g+Ish48+Uv+yD
         4x2Awf/3Ad5rlhMt8AGou/J/19JFhr5vMp5PbHUiEWznMLV/s1joRwq71BL+tpeBgQoZ
         AHDrkS0lwsbxStBzMlI+PGRSfxMj0dDz73F1EDu6pve5tK6KydYVu3ELofe2GgB+2X7r
         G48w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855113; x=1798459913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=clO7t5NqR4UQDvxvbCsnWZKCf/uaBMMd6Z3wzFnWme8=;
        b=04cQp3Z4YN5O7rbn4zo/QF+OlfUCm9Q0w7s5hziDkJWXkJ+5GpOw7xNG/KZo2P+z72
         761RJXGyUALHL4riAG8tPoZ8bwQkI15rYMbZSwHi9/dvqrzI2Y3dA2lA4qwDoJDqTOV6
         4c9b8TC6oIiEGYEr2JKKhpTQQ0l9+E2fX8N2tZATidj+qoYJb8fxSG5fOCdIVxk1L3N5
         ney++vl92G6yAjy7oLLZ0ZTAz8xo3dO9ffZtgP+Dg+Bv0B23VLP+IfWLKVm6fzYqY+as
         95neDIWrOfRPyHW3JaCKbQzLOvYWSedhsC3Q6vMne6OykTU1/T2Rx+E1ajbv7UopFkFw
         mMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855113; x=1798459913;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=clO7t5NqR4UQDvxvbCsnWZKCf/uaBMMd6Z3wzFnWme8=;
        b=NUo/lUyyw3bFP15gCUAFnjlQzeBzTK1vl4sRpyon3azytv6mGEskbv63iwY+9aHAcR
         Wkxr0lAvuil2Ivsy0j7FNLVycYN1Kox8OZBzZ7w34gDFM8fxfRZqajQHD6Z+IO/iUDtd
         yzR+ucPl5z3cxGBGlW5Pv43Hgls/DzB+FqMTBbbnscarBaTl16vDElVix12WxQPkWS+E
         /hNotnHAv9QgMO2HiPfbu/9ou/CRDxz7vbPKGRAUiGHtpfyCsGfcdSzfqTdOeyHkao0L
         ZBgo0fxJuYCTJMSwjPLrBtOvajDYv3UG2+DAUVFxMwn2Qn0d9d8Ot5vCDTVaGQkwvATZ
         qdsw==
X-Forwarded-Encrypted: i=1; AL+hErHo1CjM5EpYcYScwCGSnurCZoD4TisdPC8UlnLfKTreogNoO5KML0Q2L3EL+jRBaDHfrplARYlxNuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6a3SuLxxxgrGmYLWtv4Xs6MoXJTm89X5UAYErKqvkeiSLRwha
	5zw3Ev/ffWfVld+FVzxvN6kgCQR9YUJ83nBZ1w6+B2M2Y6RoZNh8V3jh026bPZ7RDWdvVs5N5Hd
	fYzrY6MZcJyqE5UmBUEviUklo26NyKH8=
X-Gm-Gg: AZFdTZd3o2PIQMffAVz42afiRftQhySPHpcSXaajJfBKBddBrohyhNhlcdVzfixNvsS
	x8pon7GTA08xawAbpVwV7syybaHCmD3af7uTalE018G3b6KAj3d64h9/aGrZHiRhpP32LsY+/7I
	ugYiDxrT4zsbFbPCJUCwDhSSDKd3bnMbf5QKg69EqQ0v5fYqhM1OwKfDQ/cpxVrIau39N8PQW8j
	q6guDZBl017xHq5itMfKHkHQC2Dtdxd8XVLiCvQcPdvFfDrhtfHVrtbSz3bqGJ45bnqL3j8PfOR
	kuhM2ndRX9ir2wxIB4Ha/sPMmL8eeKqgCv3Fdn1yrZuPx5UzbjsWcUuhG3XkfnRtzG7o7BjB4t7
	bLOe2GJ6J+YNSXj3GwYTJgPR/ORn7lFE4oXJBaPfz7o0FqFMyL0y+NYU4vJ0zXKOuZK2AuxpqsC
	DhC61neyUxasj311ocIfeRHUR1MQFaZUrbCeWjvw==
X-Received: by 2002:a17:907:dac:b0:c56:b40f:395b with SMTP id
 a640c23a62f3a-c599c20af00mr414160166b.6.1797855112479; Mon, 21 Dec 2026
 04:11:52 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com> <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan> <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com> <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com> <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com>
In-Reply-To: <20261221091547.GC167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Mon, 21 Dec 2026 21:11:39 +0900
X-Gm-Features: Aa3M54oXSOvT3dFMCxu25OAmH_BFE4D8MIe8FhEdjTJ3y57Msc7IKYR46zs016U
Message-ID: <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

Thank you for reproducing the stuck sideband and for reporting it to the
hardware folks.

> I suggest the just released v7.4.

We tried it today (kernel.ubuntu.com mainline build of v7.4, both machines,
two crossed cables, one run each). It behaves the same:

- Booted with both cables plugged: both links up. Pulling one cable and
  plugging it again left that link dead: unplug event 164 ms after the plug=
,
  "no switch found", PORT_CS_1 =3D 0x81220408 (Pending) on both ends.
- Booted with nothing connected, then plugged both: both failed, unplug
  121-147 ms after the plug. PORT_CS_1 =3D 0x81220408 on one machine and
  0x03220408 on the other.

Logs:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ma=
inline-v7.4-20261221

About the unexplained unplug itself, some data that may help. With the
retimer scan skipped, the drop still came 40-128 ms after the plug, so the
scan does not seem to cause it. We also connected two machines with two
crossed cables (rear upper <-> rear lower, both ways, 80 Gb/s cables, stock
7.3.0-1004):

- Booted with nothing connected, then plugged both cables: both failed the
  usual way (1 boot).
- Booted with both cables plugged: both links came up in 5 of 5 boots. One
  machine saw both hosts unplugged and found again a few seconds into boot.
- Then we pulled one cable and plugged it again: that link stayed dead. The
  other link, which we did not touch, also dropped about 1.2 s before the
  pulled one and came back by itself (1 run; the pull may have disturbed it
  mechanically).

Logs:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/re=
ar-cross-20261221

The BIOS/PD question is still with the vendor.

Thanks,

2026=E5=B9=B412=E6=9C=8821=E6=97=A5(=E6=9C=88) 18:15 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Sat, Dec 19, 2026 at 06:39:48AM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > I don't see these, did you forgot to attach?
> >
> > Sorry, they were not attached (the mail client dropped them). The same =
files
> > (redacted the same way) are here:
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/log=
s/mika-patch-20261218
> > A short reproduction page is here:
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/REP=
RODUCE.md
>
> Okay thanks!
>
> > > What if you do: tbset -r 0 -a 1 LANE_ADAPTER_CS_1.LD=3D1; sleep 1; ..=
. LD=3D0
> > > does it revive?
> >
> > Yes, it revived the port. Stock driver (no patch) on one machine, rear =
port
> > 0:1 to rear port 0:3, booted with nothing connected. The first plug lef=
t both
> > ports dead (link=3Dnone, adapter state 1, PORT_CS_1 =3D 0x00000000, "no=
 switch
> > found" and "is unplugged (state: 7)" on 0:3). Then:
> >
> >    LANE_ADP_CS_1.LD=3D1 on adapter 1, 1 s, LD=3D0
> >
> > About 0.17 s later: "0:1: hotplug: scanning", "link is up (state: 2)", =
the
> > retimer read ("disabling sideband transactions", "no switch found" at a=
bout
> > 0.3 s as before), and about 1.9 s after the LD=3D0 write "new host foun=
d" on
> > both 0-1 and 0-3. Both ports link=3Dusb4, LANE_ADP_CS_1 =3D 0x4822001e =
(CL0,
> > Gen 4, x2), PORT_CS_1 =3D 0x03220008. No reboot.
> >
> > We then repeated it over more boots (8 boots in total; each: reboot wit=
h
> > nothing connected, first plug, and if the link came up, unplug one end =
and
> > plug it again after 6-9 s). Two kinds of dead port:
> >
> >   A) dead after the FIRST plug after boot:            LD=3D1, 1 s, LD=
=3D0
> > revived it 3 of 3
> >   B) dead after a REPLUG (the link had been up):      revived 1 of 8
> >
> > The first plug itself came up in 5 of the 8 boots (no LD needed there).=
 In
> > the B cases PORT_CS_1 on adapter 1 was 0x00000000 in two and 0x81220408
> > (Pending=3D1) in six. The one B case that revived had Pending=3D1 and r=
ead
> > 0x03220008 afterwards, so the toggle can clear it. For the first B case=
 we
> > also tried a second identical toggle, a toggle on adapter 3, and both
> > adapters with LD=3D1 for 3 s: no effect. Small numbers, one machine; we=
 do not
> > know why A and B differ.
> >
> > (The distro kernel has CONFIG_USB4_DEBUGFS_WRITE off, and with Secure B=
oot
> > lockdown a debugfs file that is writable cannot even be opened for read=
ing,
> > so tbset could not be used. We wrote the same read-modify-write of
> > LANE_ADP_CS_1 from a small sysfs file in the module instead. The diff,
> > the logs and the table are here:
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/blob/main/lan=
e-disable-sysfs.diff
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/log=
s/ld-20261219)
>
> I managed to repro the sideband stuck on my side too and reported it to t=
he
> hardware folks. My repro is pretty much, loopback and then:
>
> # tbset -r 0 -a 1 "PORT_CS_2.Data[0]=3D0x5453414c"
> # tbset -r 0 -a 1 PORT_CS_1.Address=3D0x08 PORT_CS_1.Length=3D4 \
>         PORT_CS_1.Target=3D2 "PORT_CS_1.Re-timer Index=3D1" \
>         PORT_CS_1.WnR=3D1 PORT_CS_1.NR=3D0 PORT_CS_1.RC=3D0 PORT_CS_1.PND=
=3D1
> # sleep 0.02
> # tbset -r 0 -a 3 PORT_CS_19.DPR=3D1; sleep 1; tbset -r 0 -a 3 PORT_CS_19=
.DPR=3D0
>
> Then look at the PND
>
> # tbdump -r 0 -a 1 -N 1 -vv PORT_CS_1
>
> However, this is just an unfortunate side-effect of the unexplained unplu=
g
> on your system.
>
> > > You may be able to check it from the BIOS. Sometimes it's part of the=
 BIOS
> > > image itself so upgrading the BIOS may also upgrade the PD.
> >
> > Thanks, we will check the BIOS versions. Both boxes fail with BIOS 1.09=
 and
> > 1.12, so a plain BIOS difference between them does not explain it, but =
we
> > will ask the vendor whether a newer BIOS (or a separate PD update) exis=
ts.
>
> Great.
>
> > > Okay, I suggest also to try the mainline kernel just in case.
> >
> > We will. Which version would you like, the latest tag (v7.x-rcN) or the
> > current mainline head? With Secure Boot we have to build and sign it
> > ourselves, so a tag is easier for us.
>
> I suggest the just released v7.4.
