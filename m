Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021067;
	b=wzG5LAMMn3xZi9EqXzniREGadDBBCIUPHkgdhWWH+YqbMkVaPjyXLEUmIz7W1GKfJIqo
	 OSAlQb5Ba3wi05Qb0LLo4hCSdhFNTt+y8PvS+RuSClfAKBZcfaTRXorEntLf4FnMOzZxP
	 dh4+Y9no90f8y4EPs15tIsn1hvx26/MzHOi8q0cckOlr/BF5cvBFjPPVPaLN6UP7ETupR
	 ZO6GZELoySSm/EPWlZc8T1+GGIJ8fz2eEScVOGc/d6T2t0RSGayz5CN+Lsk0cTcFDNNND
	 EXBYy8/+iKpsjV7+qMZbr98EuxPSTR9vb4Kf2g0shO2kULKRCNMHZiZSTsYYFbx9URg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
	b=Xv/7jYgpyabAjmLJ/b5rtcbf8CJUSOGBnY9zQBda15DJJT59ZWKB5QbJUer+zrKHzM6+
	 1kQhojo+rWBqNIfG7xcE6SFWtxks4mKWj/cgELqMTzWpxji6sDY96vv6KFkEK7xw023Fq
	 yPpr59Ipvu8WawzxzAA1D1JsJgN0H5oDnfxPJJb903IQNQfm0rEC90O5f+EPGPE34zMnV
	 +SRW7FnVTBajUn/uoGww0re1UUO04wpQeUltAlC4Ki4ULNSuXgrHaalx2h2sYlJSrHdF8
	 687cJv7qZwd8HueZdKiOcdBMva4J1ZXyObydAlhAhNBnXhZLepkamXpRCkwjfuMnAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pyyGH/A+";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA60606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 20:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pyyGH/A+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11915665e9.2
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 12:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797021066; x=1797625866; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=pyyGH/A+O+3kuoJD5W9nUTfgO60I8YgLVYXcXK9Z18Loz3c7KTEendAdiJqT61D5VA
         QnGNCg1U0UNyJ6FxO5bjtFgHMAkbHF0P30T+eLWFs7H+XJ4y0KfW8pFH3xm2MLgVmfFe
         RO2z1gjs9Nv+z0iEt2pjmLCOl+Js6NocIcOwgyUxgGyMrFQp6tC7Tkp5ZgxbkOjPmhtE
         dncs73WNaTbDr6Q0KFcdgp6RGWmoheaVrdFj1iWLUEW0yg6T3m9HaNW+i0uw9xbPTcHj
         p2STIwXyL1ouil83oIPqhtTnLAvkOUvHJRJ5TgAtrGBhei1u62tsHcp30mYCuiVEuA0D
         9w8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021066; x=1797625866;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YNPdrBknPjP1WwAxlEWqH6le0CFazCWgcbc8+TnZruQ=;
        b=M45L041COWaEOKmZqDIgJEEiF9ItaMva8qcqByO51+7JJMk/RHU8s2zNqRWnMpbAv6
         ce6iav9cecKeAxG+O/d2uyfs7CTHrOrk7sfhlYmPROIq0HILKM4gmw9BxtULjZHkNmTr
         Z9jncV+yOsobRuzJ40m7zfLUXLc3yCas4XT72eo4E7AJ6wN+XKw76G276DvUB2mb5Leh
         qmV1kKrZOJ8zVh30sTg/AMef/swYtEy4cupXiv45I91IOB1PvmGZGbtDfE6fB2/JAJlX
         8WZ+LWRynUrMne/SjrgqZKHaFejgdFRJoGUfDg0tmtfqVgaGY0vIWJOy+l6rN3Q7Lzjj
         hBmA==
X-Forwarded-Encrypted: i=1; AL+hErF46YJPs6u/LlFX38AtsM2hZeFZdfG1pQeAj79qxbpfWgQVMAijdK5m2JC8OaAhccSnoHgPeckPvqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XIZ1LyUHlOmNCApgWmIOvR+NXR5EOTCengXEHnAoYIZlgXPtd
	1XAZoDPEVpPtIBMj1MHO+oP7swv8fLEz7dsv8DeQYFzzyUPBezEWRcYB
X-Gm-Gg: AZFdTZdL5nMtsjyYIG7hj6yv86iozwzaxJ6itsn7QTtXVgtWypfL+zHgcjFlBqUDoNn
	bKgeP/E4ykveFYJrapgzBkPRrQYVnyn2+B/LYCuMOrmRP2dRKMD5h1nuAAAEkNz1RtAlq8sdiKL
	BH4pblnO8/0yFUpYyvC58AA4ZP8gpg3tU46qExNU+uYolDbzPmKuyjVLw3SPwViBgOVlyNaZRVa
	nPnrwtZudHWGxDE7FQj5L5kpMvlJTD+YYTQ+NLAok+XPpMkQmrMiTSHoRrZ29mdzMsSE5GH2oUW
	5w9A7w8ZgUFzwkgXofLp2qipSxfuJXrCjpYg0V9QJCETQB/YDwHzqSYTAE0hLTqVPmlJJlws5Fm
	e9JvM03NkeKO97hyY2lYeK8y7MUPSr7nB3WPLnBCB13TWbiG/tUIQehJfAKb74BcPcr+QZbI/37
	jiRHCLMbKYQihZTPG9/R+b8J4a0fzR2HPWB9lsIYm8mpCgoR3Xv8KypJTaN9wuPVmiLhb5Q+7LR
	jJytxhiWSZoIywg5HyErzHbxl/jQ9qetxr0kkQu/pJN5Ow4l0d38EvpFlmQ04jX4qpdfSvXsLmK
	D1MW32AKqX/w32Wa3JTB5D7Z4LYTCDyHQYsY35wQDkd4i1rB8SNs3fapk6s=
X-Received: by 2002:a05:600c:4e01:b0:4bc:290e:3f46 with SMTP id 5b1f17b1804b1-4bc290e4118mr74572385e9.33.1797021065733;
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Received: from foxbook (bfi64.neoplus.adsl.tpnet.pl. [83.28.46.64])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm36867915e9.0.2026.12.11.12.31.03
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 11 Dec 2026 12:31:05 -0800 (PST)
Date: Fri, 11 Dec 2026 21:31:14 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Philipp Plocke <philipp.plocke@delta4.net>
Cc: Mario Limonciello <superm1@kernel.org>, mathias.nyman@intel.com,
 gregkh@linuxfoundation.org, linux-usb@vger.kernel.org,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261211213114.749d5c95.michal.pecio@gmail.com>
In-Reply-To: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
References: <323f7fe3-6fbf-45ed-8665-313753e45dd6@delta4.net>
	<20261210204623.0092a2a2.michal.pecio@gmail.com>
	<291bb21a-3a96-4587-a04d-56051da98343@kernel.org>
	<274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 18:39:50 +0100, Philipp Plocke wrote:
> I have now run these variants.=C2=A0 Test basis is v7.4-rc6 (not
> 6.12.121): a plain v7.4-rc6 build ("7.4.0-rc6-d4main") and v7.4-rc6
> plus your patch ("7.4.0-rc6-d4patch").=C2=A0 All VMs stopped, my local
> unbind workaround disabled, netconsole plus a 1 Hz ping monitor on
> another host for every run.=C2=A0 All runs shut down cleanly -- the
> netconsole log always ends with "systemd-shutdown[1]: Powering off.",
> no panic, no hang.
>=20
>  =C2=A0 Run=C2=A0 Kernel=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 Measure=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 Result
>  =C2=A0 ---=C2=A0 -----------------=C2=A0 ---------------------------- --=
--------------
>  =C2=A0 B0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 none (reference)=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
 warm start ~30 s
>  =C2=A0 A1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:01:00.0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 NO warm start
>  =C2=A0 A2=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 unbind 0000:06:00.3/4=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 B=C2=A0=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 wakeup disabled =
on all three=C2=A0 warm start ~30 s
>  =C2=A0 C1=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch)=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 warm start =
~30 s
>  =C2=A0 C2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 none (your patch, 2nd run)=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D1=C2=A0=C2=A0 7.4.0-rc6-d4main=C2=A0=C2=A0 runtime PM off for 01=
:00.0=C2=A0=C2=A0=C2=A0 warm start ~30 s
>  =C2=A0 D2=C2=A0=C2=A0 7.4.0-rc6-d4patch=C2=A0 runtime PM off for 01:00.0=
=C2=A0=C2=A0=C2=A0 warm start ~30 s
>=20
> The three controllers are 0000:01:00.0 (AMD 500 Series Chipset USB 3.1
> xHCI) and 0000:06:00.3/0000:06:00.4 (AMD Renoir/Cezanne USB 3.1 xHCI).
>=20
> So unbinding only the chipset controller 0000:01:00.0 is enough to
> get a clean, persistent power-off, while unbinding the APU controllers
> or disabling wakeup via sysfs changes nothing.=C2=A0 This points to the
> chipset controller, and the regular power/wakeup flag does not
> prevent the warm start.

Right, 01:00.0 must be the culprit. Still not sure why unbinding it
makes a difference. I thought that this was having a side effect od
disabling wakeup, but it seems to be something else.

> A udev rule on this machine sets power/control=3Dauto for all three xHCI
> controllers.=C2=A0 Setting 0000:01:00.0 to power/control=3Don (runtime PM
> off, controller active) for D1/D2 did not change the outcome.
>=20
>  > Also, if reverting 555040535119 or its backports helps, I suppose we
>  > could try clearing the OS_OWNED bit in xhci_shutdown() - see below. =20
>=20
> Reverting the stable backport 1ea683080998 on top of 6.12.120 gave a
> clean power-off in two independent runs.=C2=A0 With your patch on top of
> v7.4-rc6 (C1/C2, and D2) the warm start still happens.=C2=A0 In all patch=
ed
> runs it printed USBLEGSUP only for the two APU controllers:
>=20
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.4: USBLEGSUP 00000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 01000401
>  =C2=A0=C2=A0=C2=A0 xhci_hcd 0000:06:00.3: USBLEGSUP 00000401
>=20
> The chipset controller 0000:01:00.0 printed nothing, also in D2 where
> it was kept active.=C2=A0 I cannot tell whether 0000:01:00.0 has no USB
> legacy capability or whether xhci_shutdown() is not reached for it

I suspect that netconsole stops working due to the NIC receiving its
own shutdown call after 06:00.x but before 01:00.0. You could patch its
driver to do nothing on shutdown, or use a serial cable instead.

This xHCI chip must have legacy support capability, because otherwise
it wouldn't be affected by 555040535119. My patch seems to be working
as expected, so it likely works on 01:00.0 as well, but for whatever
reason clearing that bit at that time seems insufficient.

There is one quirk which puts the controller into D3hot on shutdown,
supposedly to fix spurious wakeups on some Intel systems. Does it make
a difference if you boot with xhci_hcd.quirks=3D0x40000 ?

Regards,
Michal
