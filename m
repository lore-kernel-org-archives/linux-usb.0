Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797980735;
	b=418vPjBhg81RRDyn0RJD1UoGOWN22lfi9rU/Ea9d6wx8roujehFvwyFDm8savkW1tjH+
	 EIPf5zDRKXkzs+QKwB0AR3N9cWHwC33Ds3pbEScmq6NgSEL8AXyQPYLlzko+Q3JuHF7f+
	 dC5lYIMpJZlA9DojcBEzscgSp34Oo4M+MUAyFG7Tr9ZwPKlkM5tMMyD0h6jb8DoJaIdEz
	 YHYtaDiGpgQ0+qIjTDYtNKVyWhA6H8XDpKceaZZgHLH+CUkG59NlYzkAY+s4FFktWyjla
	 47l/hUkNPLDYq/58ccSvzGo2666Gjgcsn2aAC7jnYjckplnbBCS2rDSXU2TzPIvPZxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Lq8xhZKfLhsoJaWzRqPeq1GtPDnAaRVQ4dqDQw3VOIQ=;
	b=1cAXm+33Hv3J14HRP0CSuUV26d9ygCAx22fLn7T913PR1CFZ3Nju7aGurmahnl3k5j4M
	 bf19YSjxlqYh8upnC28VjPRNMG9pxcRQum1ArBLT0jKq4YEkK0qnoUqJBmd7ssVOrVGKx
	 gVNaGSjRmTzfbA4+v/GlaCYUCmP3KYeIOr03tCe1Ypp0d3DM2obnjmmYAowU1N7DObW3n
	 kL8aTeDib2xoisMZ45yxwJx6MipOgwFdKzRHjdFKVtxts86sSUpoHoxjrF9smXXJscuS/
	 f5T6KYP6K/oYehBthtieeh2M5ZFoliPbwYsN8E8nkiboiKP7GPkVoxjfLeAW6XBSpnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmYixxlf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.135
Received: from mail-ej2-f7.google.com (mail-ej2-f7.google.com [74.125.228.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC45606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 23:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BmYixxlf
Received: by mail-ej2-f7.google.com with SMTP id a640c23a62f3a-c598f1d97daso17854266b.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 15:05:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797980733; cv=none;
        d=google.com; s=arc-20260327;
        b=NgcKGjm7FVN8EaSsl+RUP9x97IVB+sMrnHMq1NaXl7gW8cKZgqBifg8U8MDMZQSAdI
         bQomSk0yCKnQxevBL3sTTZdyzgzwjh6kMeOixkLu0D/nO5LxuRkE5WRAxipeOFPof559
         lNvXabFTfcZ2OLutMuiJgVkYZhZjHSQ3F4YVK0KGJzdN6SIlLSDgQgupmrkfUtYP0Tsr
         bV6GO5L2KbLhD5OEk/lLBOupqP/0wb5OYHUVuGM08t3M3am0LBTZXLL49WLbHX0h10eX
         tIgc+yIFSl3PIY+pijmHV3VP2NnNhAiFV1IgpzxyAnPv5v49wBwQOG1eIO8J7Ur/8anD
         rxNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lq8xhZKfLhsoJaWzRqPeq1GtPDnAaRVQ4dqDQw3VOIQ=;
        fh=1sBMe5/zP0TSKQP1QkIAbgvGVux/bL7TEIu4KQEAvUs=;
        b=flfs8u8NPakX8KqnzhuZoTkpldAPsRzmJzMpl5CzxqyS5J1+0Cuhe5nTh+hNt3E2RE
         6sjyTodb33AztS5pfB3907YbdINZ3iVzR626WojVZ/yntaVqJ8GPw6hwARjvyGxoSsKm
         EteN8MUIOeawY2XJV+sVQ1g0vRtZgWxsZ1IHzs//9YmQ/Bj02N2O1U05KItsw/8cLXEW
         l6XMytJXI6myRW9ypFC6JzNIY7vWyH46glqcgRN2ibbs6Q007BEcbkKf3Hvim4+NwuRp
         Qyqp/GF51ak+n5nXbACXuGXJgb8oQXQgVna0w6q2Kw9lwzibMDWAswjqVPscY+5xz3DT
         j4sA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980733; x=1798585533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lq8xhZKfLhsoJaWzRqPeq1GtPDnAaRVQ4dqDQw3VOIQ=;
        b=BmYixxlfJhluuHPgfoXpoZ08yVD85sUCXimtbsE94v7oDtSJgB6JlKgzoqPnWjyuzI
         k7uXh+m13qoorhVZV23kEdMQjiQevwkQpEhBLaWD7KSRET/Jlx/rF+jfCBLdCopDb0Kt
         9q95AhXSq4HANPDFL6OPPcgtgGFJgJs7jxEKotrZKp2OG4s+ptIMiNzs9aftgRMk/rFO
         2EgywkEtE34OGBL5OBZWVKO7QymXquWx5Nib+p6ZCT8mIE4h70qiyZWeE6xHF17DnRWL
         vA9vJGS7ULF5BYtAE7/OXBs7/Hy/fmmDX74yl4mpurRLXYnoNx65h4j4BVcqvJ+1/JfW
         qhKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980733; x=1798585533;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq8xhZKfLhsoJaWzRqPeq1GtPDnAaRVQ4dqDQw3VOIQ=;
        b=wEoRkp5IuwPS8DnisTVy1+g1ySZAK1xwbKcG/wR8X9ZZNmdGchB9YhzsO6ThI+Ciud
         2Y+gqtpBxAlbjHmAQRXbjpt0vNAmPHwSZB6BVDPJvdl6FTynXWlNY/y+6gY6LPgLgHN6
         ZQmlClED9kYJ6XhmXlQHJmMAfwMzAFk/6KXjxd89GgsEZiOW62m3Lekhq6VkheulcW0S
         afNoKTbWSaOKe4YdISGPEegMntZpmPS9VPTKVTH7jn5V0e9nz8QTWlSNgfSxNlPBWRjA
         uqHz9QcT/d87qQ8uurnhodkkwv8/oFlUMlSZ7OS9IkoVH7SDD5zbQCjbxrKd2Ryu93Ti
         oVfw==
X-Forwarded-Encrypted: i=1; AL+hErHe4r09ab7pfIHtFdeT7SlB3vRgqA7YrcE3f29WOk+iRj8CyfH5LI1ud1XVTTymOp67vAUhP3e48xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+fnCSEC5bUv1slQnKw2Tx8htTHmEgjErDsVbPCkFy4+IOZZCV
	QT785br6ek8Gn7l+x8OcZS3pt11ne3llAIuPiexis7qtDghwg4kBGs3yxXUCLU/ExtfO5Jt2n+y
	L0twUYNnoiQhkIgMSxub/UmU5FSNQZW0=
X-Gm-Gg: AZFdTZezoDTa6Mih4pjDTI38r8Oev2EFJGegEzPyBPpW0uSjsrZgUy1xIaQDUztWn5o
	Of4zjbDH3ysP4o9gDyY0Ytqo1K46dW8X95r4+oDv2swcyCifrBwneVZpXBLCAh1crubmSO1LoUo
	vwRvcqI7ilZa/y5ymw6tRupVvINqzbRCDT961UrVHVrKMmfgeJp45TQVFXB/dh6jN3KTT34CwTy
	arukHFN4iRobDOeXg1M2L0oTxIXw8+1GMls9ykTxzh34oSpcqI/ea1jtVya04pQkwJ9ub45VEHL
	1s1l8tiLI0ZG0ZN5LIXRYeVKLXTgyEWws9ooTfmfAl/HAIXIRBMLHSUqZmVF3PjGWmAYzxYKHuH
	k3PQ+JoIX13uEEcIOE+O4n+7nCCPiBBs/LmW2yRSW9+V8ZabS2akbdY+9s1wCmCKtqOFakJJ6EH
	AfNMpKPscdU3Y/IDv4ukz9spBEnsFpgLDXayhZ0Ea/0AEZlylX
X-Received: by 2002:a17:907:3d52:b0:c55:1e95:d68 with SMTP id
 a640c23a62f3a-c59ea827582mr261580266b.23.1797980732679; Tue, 22 Dec 2026
 15:05:32 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218132643.GB167635@black.igk.intel.com> <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com> <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com> <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
 <20261221152439.GE167635@black.igk.intel.com> <CAKj1K6FHA0PhqhxLitBRUkSe-0RKX20kU9hN_=jkaYTmpjdyOw@mail.gmail.com>
 <20261222063210.GF167635@black.igk.intel.com> <CAKj1K6EPk_SCDb-EZ40bhiZagAu51DNwSgyj6c5tiZrw0aASPw@mail.gmail.com>
 <20261222072834.GI167635@black.igk.intel.com>
In-Reply-To: <20261222072834.GI167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Wed, 23 Dec 2026 08:05:18 +0900
X-Gm-Features: Aa3M54rDA72OUgjfQqpi6aF4X1GAXUFunQlYWC1rkYvJBymd-G6A1pmiFbPl0Eo
Message-ID: <CAKj1K6GUVdzc3Eu5FXR1O0DMM0824wKoHj3FT=6-apj-GDvzOA@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> It is possible that the same unplug happens but it goes unnoticed because
> at the moment Windows does not access the sideband.

That fits what we see on Linux with 80 Gb/s cables. With the retimer scan
skipped for the host-to-host case, the early unplug still happens, a new
plug event follows about 165 ms later and the link comes up by itself: 9 of=
 9
plugs so far, about 1.5 s from the plug to "new host found" in the last two=
.

We also tried the skip with the 40 Gb/s cable (Gen 3) today, one run. There
the unplug came 48-50 ms after the plug and no new plug event followed, so
the link stayed down even though the driver did not start a retimer scan.
The ports were not stuck, though: after changing back to the 80 Gb/s cables
both links came up without a reboot.

So the Gen 3 case looks like it is below the driver, which points to the PD
as you said. For the 80 Gb/s case, would it be acceptable for Linux not to
read the retimers of a host-to-host link on hotplug, or is that access
needed there? If you ever want to try something in that direction, we are
happy to test it.

Logs:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/sk=
ip-gen3-20261223

Thanks,

2026=E5=B9=B412=E6=9C=8822=E6=97=A5(=E7=81=AB) 16:28 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Tue, Dec 22, 2026 at 04:24:19PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > > So at this point I don't see any reasonable software way of handling =
this.
> > > My suspect still is the PD and for that I can't help. I suggest worki=
ng
> > > with the vendor to get that one sorted out.
> >
> > Understood. We have already asked the vendor about the PD firmware and =
will
> > now pass on your conclusion. If they give us a new BIOS or PD firmware,=
 we
> > will test it the same way and report the result here.
> >
> > One thing I should have mentioned earlier: the vendor told us that they=
 do
> > not see the problem when both machines run Windows 11. We have not veri=
fied
> > this ourselves, and we do not know whether the early unplug is absent t=
here
> > or happens and recovers. We will ask them.
>
> It is possible that the same unplug happens but it goes unnoticed because
> at the moment Windows does not access the sideband.
>
> > If the hardware folks need anything measured on these boxes for the stu=
ck
> > sideband, we are happy to run it.
>
> Sure. Since I was able to repro this myself and provided them the steps
> they should be able to repro on their side as well.
