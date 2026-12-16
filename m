Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439391;
	b=l8tXEponNXHz2d9hydruPw56hPw5FKceIP3jYwJ74JgA1hJtEUW8ruYo4qJSU22oVjJk
	 n5uS5+/dplv5bbu2SFbIAWNslgm2bAEhtz6U4w3qMWvrh6AUDtCiyqDF/UV9Cox573fPh
	 /V8RAebiLtmjcFSTKiKUfAMy5JITLADcslD/Onek2M8OtXqlOXHYdqgCTQC4zCHKde+kD
	 6c+4KJq77+kZEsBgKf4oG7svr5LRXEazmLY242Pf+qS1B+eUHccMZezyxasKN3lvwm5Ou
	 TeuW6w6YXRD0rZvKjmAYKd0Hr31Iko6QC0SINbBSzLpCeo7QmVjct82dXNRIsyFTAUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8RfimMTlVnpK6nSThy9gxmd7PQHB+ppbzuuYuxfHfJU=;
	b=alTCXrjHa27+PVMqmQQFfVHSbwiPTyI4tFbgX1RqFEWIeXIRcxzvxBNg/o6dMbPsV8pX
	 o2RchysIB+6/9cNJtipVItJXHWm7HmaibZW4daI9ntZUXj5r4jSjAURgmOXLLdbIHNwsL
	 gepzsfkpJq7CrPpauneXy8A5afdSe6JkqomQeoySaGQ95jd8/dMjJ+dE3WPgozRtXpNuA
	 PB1St+fywtf241BjWOdczC7GeteICeIwjhgdzKkSVLCA5nVrADl+xm5vXNgWKt6ApI0FP
	 ONpDWQy+H/Xsh2miRmaoHtEKZIkG4ldMDk/VBfetIlupYUVWSQ3Oly9Ukl6wQMa/FqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gawronskikot.com;
	spf=pass smtp.mailfrom=gawronskikot.com;
	dkim=pass header.d=gawronskikot.com header.i=@gawronskikot.com header.a=rsa-sha256 header.s=google header.b=d1eAaJBl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C89B606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 16:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C89B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gawronskikot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gawronskikot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gawronskikot.com header.i=@gawronskikot.com header.a=rsa-sha256 header.s=google header.b=d1eAaJBl
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so2022867a12.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 08:43:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439389; cv=none;
        d=google.com; s=arc-20260327;
        b=BLHb9tlPy3c9QV8tbHpY5bnih2SK2I4jjzdvrFtK6ACYx2Xd2ujU2lNC0SGL4JpoO+
         ZTZyw1IUP2FZ/tUld/4wBlhcMn+rYnhcHXfBVsctc8Q8/l2YeqPfAO2wE7u83Ko/H6zd
         00kNJbU7Xg/31nDNh9bFKAuUPBllJBCEOaMzLBT56VloBiI41KdTdKTgHStWclOJ0RHn
         hm0WJ63kkcjgSCuRMVHm+qukLVrFWohHF6bS/DKysUUrimyysQJsQ90sBVxjl4ZFPhtR
         e9HQxemmRhRLocVgijNbUY7E4mZt6wKfyO01UxKauHvf1hxTtZMo7eO4dP6OU9WJCw6I
         cCCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8RfimMTlVnpK6nSThy9gxmd7PQHB+ppbzuuYuxfHfJU=;
        fh=VimqKRrJCN9rdcfuq5onff2+63396vNbthBTDDSyxg0=;
        b=IJYSpmwUNWfakHJiHggZdQekx6/C9p0XinlsR2Ih64DlWnIlZPuHWPsuimXNO+A4/P
         mV6zBCWwFOq2gJ7vDnBfxkuBWDfa4kVzqY+9zGI3TwKGkkTXKD8GaAbC0lHxIYhuL53S
         9f00MNmKg02/N64inhTo6kHQF5/DAdYi1Zq5UiVoVKqaR9eiB7mIw6+r2IQkcTdvaiIQ
         Xj6BW4CiLLD5G3/nKeroJh/O1MknveUT63oVx7omSxmJgylXPr6A1dfwLWHWqvOpHLDY
         bsXuRqTl303BZkfhtLrNTkssWhK+0mqwzh2VyoI17r/qPcu1/UnG4aPdOLW+SdGOlS/e
         Nasw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gawronskikot.com; s=google; t=1797439389; x=1798044189; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8RfimMTlVnpK6nSThy9gxmd7PQHB+ppbzuuYuxfHfJU=;
        b=d1eAaJBlAUxFLCg4lNmQwir2hk1LkK+3POIpp8jF3aRxpGJohQ18rzRo1SSyLAjt09
         gOnvaVOrTTUxDYI2ATwDHudwmLb9bLAmS/OnaGXbCitmFhClqVXNRz5cv925btMitoBg
         +ZYgpWvAN3vICWPZyvRsPo1Kzh3s+t/YiHkoSF6Q+7yoetmbT1CMdd16+W1aC9g5mOKR
         JBGvD+1aeUnpUYMKI+kblajZZnTDJo+GmnMP4CoJl32ELjE4b+BdsEFeKO0IOF/ibT5u
         0ZF6uSXxLdlNDBXa71Riy4vMZYgzj5M84HwCPLHrzUtRqUD0FECfQNDau5PHDUMwnm9G
         araA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439389; x=1798044189;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8RfimMTlVnpK6nSThy9gxmd7PQHB+ppbzuuYuxfHfJU=;
        b=0m5LweDXCrY1OONQSbQjxOnEmp4w53jkiNi0niz66XV10DFayBkWqNTUNIBgsEZ3Zv
         sQHUKu3AujZjzAK8FXxgn8M/H3EHuRvaQv9K3TYjaCOM3yEtyU0/csX6X1yPp50lhs3z
         0WMgeXVn/lEkQgG8PSLWJNnGCrY59fwrfbr1V/C8816RCQJHVTRrh9gd7SbVtuJ49qI2
         wtObTRHvWu1/a5qHLED8p2aVEjPBAnd3lcS9J5NizbHLWzIIDf2dnENb9kaV26chKiSE
         s0xOEfjtWDvwYtJ7I0Uz37kgoxHOyge1HX/QYA38PpYzIznzQ/QtBWrQwPOjW8YFVj4Z
         zMRQ==
X-Gm-Message-State: AB4q+uH4eoJMNxcxgpJlF2SLyuTeJPqTbXaYCrVK9EaOoM8w7HG1WRCQ
	WudtLZ83VwQaOWngrX64WKb6kk18ygOeY+mDkwPPtCawuWFj8aSQl7nvRXk9fTgF93xXsOzYZfZ
	/+A9TCTr9m9BiGtSApTLjmKvOSKl0pl0sULZT6ryYjWh1jQz921G56qdCxQ==
X-Gm-Gg: AZFdTZd+29pIzwnPje7OIldOzcHNisSnOBVWMYKXUuNQdxjddX+UMx2+boLPBR1KPTP
	qMhVLUXzilvymd09qA11CR3uuIFWfjgDGb92YoRmrflbGrKD/TTHUhWAYxK6gRi8aL+x46c+Je6
	Iel74Taw5aW163nlz2/qoUWDNVG4S9UpL644fgEwosoMSwoU18EmJnhKMWkCECsdtDVRLTGEqbd
	u8mv20wxP0FDIISJIKwbqWwwA2eycgLsTq3YtJy6kM6hi4HsWUUK4tWwIazJe1TG2UUjVckswr5
	dswJ3CBgjKKs6tcDZFYnup0uwUI7JdURbjRrqdweI6KlIcTgyVUPTLarlpyZ933ZDp6xdRvFJtS
	SQA/TN4bkpGkEkSznvkg6qGUA7bSNY87KnXQa1KB2VYh7SmGA3+cky1+cMOJ4t405XHV5syQxeT
	tAdDoDEC5zn5QyRzY6epJiPHeddezo+rC/U1RjM/f/JDgGrJPd/BHf9y4vLjdMEh+rp9WBMnbLQ
	31Brez2fgwkEcVmP/S/dZhqlqGvBJPTYz+lRfhc2r/7I5XD6iG7WXLBeg+ayT+TCTDKBM7eaRYs
	H0/EZPXYmhYCQWCIaZ7+2YaDcBk5gHjaoWg=
X-Received: by 2002:a17:907:940d:b0:c55:5ff7:b065 with SMTP id
 a640c23a62f3a-c566e3f2222mr303182166b.13.1797439389248; Wed, 16 Dec 2026
 08:43:09 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHLUh984ekPUaovVqrUaC7=6Uzf6kbRoYHqf26sj2m6raqGWOQ@mail.gmail.com>
 <CAHLUh98X+CsOfJ+GPsPQb_VF8hPyrxfsJUTqQq4J1-SK=rErdQ@mail.gmail.com>
In-Reply-To: <CAHLUh98X+CsOfJ+GPsPQb_VF8hPyrxfsJUTqQq4J1-SK=rErdQ@mail.gmail.com>
From: Michal Gawronski-Kot <michal@gawronskikot.com>
Date: Wed, 16 Dec 2026 16:42:58 +0000
X-Gm-Features: Aa3M54pJ1--RGPL_GcIhZ4xWyW3IzEf8i97PxNlh61Me2NllS7f7MnqIavajHtM
Message-ID: <CAHLUh98x3wMb7nPv7DaKisOAhkZEzXp-ezKdfBOsHji8fSpe-Q@mail.gmail.com>
Subject: Re: xhci_hcd: AMD Matisse [1022:149c] dies during S3 suspend entry
 ("not responding to stop endpoint command")
To: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Following up with more data. Still happening on 7.3.8.

Since 15 Nov the controller has died on 12 of 12 deep (S3) suspend
entries made while it was alive (7.3.4, 7.3.7, 7.3.8), almost always
the first one after boot or after a rebind. On 6-7 Dec, deep suspend
was repeatedly aborted by a userspace freeze failure and the kernel
retried with s2idle; the controller survived ~9 of those s2idle
cycles, then died on the first deep entry that went through.

Correction to my first mail: I suggested a 7.3.1 regression, but 7.3.1
has no USB/PCI/PM changes, so I no longer think a kernel change
started this.

I captured xhci dynamic debug + trace events across one failing S3
entry on 7.3.8. Sequence on 0000:56:00.3 [1022:149c]:

- 7-4 is the USB2 half of a Lexar Workflow HR2 hub (05dc:ba08). Its
USB2 side has nothing active behind it, so it is runtime-suspended
(U3, remote wakeup on). Its USB3 peer 8-4 is put in U3 during system
suspend.
- 7-4 is then autoresumed for system suspend (power/wakeup is
disabled, so the wakeup setting changes): port goes Resume -> U0, PED
set.
- GET_STATUS (bmRequestType 0x80, bRequest 0, wLength 2) is queued on
slot 3 ep0 and the doorbell rung. No transfer event ever comes.
- After the 5 s control timeout the URB is cancelled: Stop Endpoint
(slot 3, ep 1) is queued and never completes:
    Command timeout, USBSTS: 0x00000010 PCD
    xHCI host not responding to stop endpoint command
    HC died; cleaning up
    Refused to change power state from D0 to D3hot

Hubs on the other controller (07:00.1) go through the same
autoresume-during-suspend on every cycle without problems.

Also on the same root hub: port 7-3 has a low-speed device stuck with
PR set (descriptor read error -71); it never enumerates.

I have the full trace (~130 MB) and dyndbg kernel log and can
reproduce on demand, so I'm happy to test patches or collect anything
else.

Thanks,
Michal

On Wed, Dec 16, 2026 at 2:35=E2=80=AFPM Michal Gawronski-Kot
<michal@gawronskikot.com> wrote:
>
> Hi,
>
> Following up on this: still happening on 7.3.8. That's five deaths so
> far on every kernel from 7.3.1 to 7.3.8, nearly always on the first S3
> entry after boot (or after rebinding the controller).
>
> Today's occurrence (7.3.8, first suspend after boot):
>
>   PM: suspend entry (deep)
>   xhci_hcd 0000:56:00.3: xHCI host not responding to stop endpoint comman=
d
>   xhci_hcd 0000:56:00.3: xHCI host controller not responding, assume dead
>   xhci_hcd 0000:56:00.3: HC died; cleaning up
>   xhci_hcd 0000:56:00.3: Refused to change power state from D0 to D3hot
>
> Buses 7/8 stay dead after resume until the controller is unbound and rebo=
und.
> I can reproduce it reliably and am happy to run a debug patch or
> capture xhci dynamic debug / tracing output during suspend if that
> would help. Let me know what you'd like collected.
>
> On Thu, Nov 26, 2026 at 3:43=E2=80=AFPM Michal Gawronski-Kot
> <michal@gawronskikot.com> wrote:
> >
> > Hi,
> >
> > This looks like the same failure as the AMD Raphael/Granite Ridge [1022=
:15b8]
> > report on linux-usb (Martin Alderson, March-July 2026): the controller =
times out
> > a Stop Endpoint command while *entering* S3, is declared dead, and stay=
s dead
> > across all later resumes until the driver is unbound and rebound. Repor=
ting it
> > because it also hits the older Matisse/Starship CPU-integrated controll=
er, and
> > here it fails on every suspend I have observed with the controller aliv=
e.
> >
> > Hardware
> >   CPU:    AMD Ryzen 7 5800X
> >   Board:  Gigabyte X570 AORUS MASTER, BIOS F39g (2025-03-11)
> >   xHCI:   56:00.3 [1022:149c] Matisse USB 3.0 Host Controller (buses 7/=
8)
> >   Same device: 56:00.4 [1022:1487] Starship/Matisse HD Audio Controller
> >   Parent: 00:08.1 [1022:1484] Starship/Matisse Internal PCIe GPP Bridge
> >   Sleep:  S3 (deep)
> >
> > Kernel
> >   Reproduced on 7.3.1 and 7.3.4 (NixOS builds).
> >
> > Devices on the failing controller
> >   8-2    046d:086b Logi 4K Stream Edition (uvc + usb-audio + HID
> > consumer control)
> >   8-4    05dc:ba08 Lexar Workflow HR2 hub with SD/CF reader modules
> > (usb-storage)
> >   7-3    unknown low-speed device that fails enumeration with -71 at ev=
ery
> >          controller start, then stays quiet (bad cable or device)
> >
> > Log, 7.3.4, first suspend after boot
> >   [ 6396.666196] Freezing remaining freezable tasks completed (elapsed
> > 2.737 seconds)
> >   [ 6396.672080] xhci_hcd 0000:56:00.3: xHCI host not responding to
> > stop endpoint command
> >   [ 6396.672426] xhci_hcd 0000:56:00.3: xHCI host controller not
> > responding, assume dead
> >   [ 6396.672876] xhci_hcd 0000:56:00.3: HC died; cleaning up
> >   [ 6396.674622] xhci_hcd 0000:56:00.3: Refused to change power state
> > from D0 to D3hot
> >   [ 6396.674891] ACPI: PM: Preparing to enter system sleep state S3
> >   ...
> >   (after resume) usb 7-4 / 8-2 / 8-4.* : USB disconnect
> >
> > Log, 7.3.1, ~6 days uptime. Here (and in the second 7.3.4 failure) the =
HDA
> > function on the same device also refused D3hot:
> >   [501011.853447] xhci_hcd 0000:56:00.3: xHCI host not responding to
> > stop endpoint command
> >   [501011.854012] xhci_hcd 0000:56:00.3: xHCI host controller not
> > responding, assume dead
> >   [501011.854325] xhci_hcd 0000:56:00.3: HC died; cleaning up
> >   [501011.854648] xhci_hcd 0000:56:00.3: Refused to change power state
> > from D0 to D3hot
> >   [501011.854940] snd_hda_intel 0000:56:00.4: Refused to change power
> > state from D0 to D3hot
> >   [501011.856476] ACPI: PM: Preparing to enter system sleep state S3
> >
> > Frequency
> >   Four occurrences: 2026-11-12 and 2026-11-20 on 7.3.1, twice on 2026-1=
1-26
> >   on 7.3.4 (first suspend after boot, then again on the first suspend a=
fter
> >   rebinding the controller, where the HDA function also refused D3hot).
> >   Each one was the first suspend after boot or after rebinding the cont=
roller.
> >   I have not seen the controller survive a suspend while live on 7.3.x.=
 Once
> >   dead it stays dead, so later suspends tell me nothing. There are no U=
SB
> >   errors on that controller before the failing suspend.
> >
> >   The webcam's microphone is a PipeWire source on this desktop, and its
> >   usb-audio interface is opened from time to time ("current rate 16000 =
is
> >   different from the runtime rate 48000"). A transfer in flight at port
> >   suspend is therefore plausible, as in the hid-logitech-dj analysis on=
 the
> >   Raphael thread. Not yet confirmed by unplugging the webcam.
> >
> > Side effect on 7.3.4
> >   On the first 7.3.4 failure the machine could not be woken by the USB
> >   keyboard or mouse, which sit on a different controller (07:00.1, chip=
set,
> >   ACPI BXBR; wakeup enabled along the whole path), so it took the power
> >   button. The next suspend, with 56:00.3 already dead (so nothing faile=
d
> >   during suspend entry), woke from the mouse normally. USB wake had wor=
ked
> >   reliably for months before this, and it did not break on the two 7.3.=
1
> >   failures. So the failed suspend entry seems able to break wake from o=
ther
> >   controllers too, but not every time.
> >
> > Recovery
> >   echo 0000:56:00.3 > /sys/bus/pci/drivers/xhci_hcd/unbind
> >   echo 0000:56:00.3 > /sys/bus/pci/drivers/xhci_hcd/bind
> >   Everything re-enumerates normally.
> >
> > Regression?
> >   I don't remember seeing this on 7.2.11 or 7.3.0, but I have not bisec=
ted,
> >   and the 7.3.1 stable changelog has no xhci changes.
> >
> > Happy to test patches, capture xhci dynamic debug or trace events befor=
e
> > suspend, or try Mathias' debug_hc_died_cmdring_race branch.
> >
> > Related
> >   - linux-usb: "xhci_hcd: AMD Raphael/Granite Ridge USB 2.0 ..." [1022:=
15b8]
> >     https://ratatoskr.run/linux-usb/2026/03/8893441/t
> >   - bugzilla 221073 (Strix Halo [1022:1587], resume from s2idle; simila=
r log,
> >     different trigger)
> >
> > Thanks,
> > Michal Gawronski-Kot
