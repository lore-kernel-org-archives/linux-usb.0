Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431720;
	b=uDMyD6dLcqjBgCBHW2Iap213yxWZcOAp9zgMqvXEiVBRk11adn0CyZxsPbSp8hUHF0fO
	 fnKhTb9W5TQ2c8WeU6KDrxHcUWfGw8jJttX+nJi/6W2QCQoqJc6I1Vfd7rSXmVPt5RaGz
	 N3px91k4217NTdPKbcN+qNbxR79oCeeNa4PlsdSSXJ9z9w0eFwwGs+3JCKur83cyZYodA
	 iNuDrJodPMmfEIMyCnE3AUL5WZbJWk3DSZxj5WJ2Yr0DHwAcFgaDKa/aKnoYdJKFMwQ1D
	 QYQ/WSlGLerYTUWbGU8y88X/qpn6HJBvy2whLokU/h4DoLve0A1afeUq5cV+OG6JQwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BM8iFLLAhg/vzZS/NPXzdpxL7Y0pnxop/H9548Pn7Fo=;
	b=jKWmVwyjKhb+3jUdO2R6XSVJpql6kk25cwO4KPDmHn6TBtiYl2zOurIaxTchNb1OVX2x
	 HLbWtklpQU8HmDXIXaH1wlYO2+iemAniAaRd2G4zjLMXHZsR67JcHNHKQssT3wFl/v1WP
	 njZvTD9BHXtyHCCOiQGdz1qHqPEgwjeaB8DAS9OH8gh8liCRL3oJaHAoe9cfcT28pswnz
	 QHlNoFoxcypIVSSe8s9vwk+l+b5Tt83mpdIcd64FmF6CkuAuSinpK7unySybgG1qi8eLw
	 BlickIuSuEuzNuRLftb8tIIofJzwY3GFso7xXfvOUqZUXdXUn5BdBQmax8+bfBpLTdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gawronskikot.com;
	spf=pass smtp.mailfrom=gawronskikot.com;
	dkim=pass header.d=gawronskikot.com header.i=@gawronskikot.com header.a=rsa-sha256 header.s=google header.b=grHpUmrO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA55C606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA55C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gawronskikot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gawronskikot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gawronskikot.com header.i=@gawronskikot.com header.a=rsa-sha256 header.s=google header.b=grHpUmrO
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2541282a12.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 06:35:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431718; cv=none;
        d=google.com; s=arc-20260327;
        b=SdfiA8hm3GkklGzra4etrE4B2HUiclp6pWKTSH5zJ+PFHPjEWLEdXPi8255dXcAQWq
         E7w5a7uEGRcujLBeITteAUmkm56ykAn+0seqbu2xLO/xhn5ggtEHh3NwiAxqOceL7AUP
         WTtkG0bx+Gx2FsLIBSNnfL5f6nu7s9TvBhuejVpNqXuYw+4A60eh5jgqhTdeBpMMe2tg
         cxma10B/4SixmM5zvXB5BL3VDgISbLRgJxdpT0L9fORiJGI7bYwfr+mXs0T9JKKTjxe3
         RV+TfFzV+5lpRzeOG5TLXM5uHcW1wJ4HEJ+h0jvF1LK2HSXzpsYxCikBemCM0LizXOGr
         VsnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BM8iFLLAhg/vzZS/NPXzdpxL7Y0pnxop/H9548Pn7Fo=;
        fh=VimqKRrJCN9rdcfuq5onff2+63396vNbthBTDDSyxg0=;
        b=r7/1/9dYbTLeRJigc1D8UPjWBe89nWgQWhmGGgIKLuXVolZTxC1jRYwLqkGocfBANc
         S6TiY7Mwyz7mAGvGe/dJb1JtcRXGelu2hw4H/10WiczfOnghL9d5I0hfv74xQ3DBJk44
         8BboduxPA2Jg1zPVZUYqqFJqtdnbVmvomCcDVHARmAtC/3J7FMofEFlr996dyJrrumq6
         Qc0v+zQbO+Qdi3l338CZgskndGP5IftIwPck02041iROR9VSoct9WRTp7YkiA3TleGOl
         VDduoHL3KDVfIfUPAktZ4kDhflSo/v+oli0DHoVdtOHa/g1gkKOwNSyT9WB0Usx6mxYh
         4fnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gawronskikot.com; s=google; t=1797431718; x=1798036518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BM8iFLLAhg/vzZS/NPXzdpxL7Y0pnxop/H9548Pn7Fo=;
        b=grHpUmrOMqC3jwZCTox8jt5WW3vpHapki2AZjxz9y9Wsr9N3RV1bF5bX/clD2fgRqM
         CmS9MqLqfAe+rF73qIvKWkt3gQHkTzZP+G1bBvb6i7AIyNtjvucI6KMnVfqTVlusOsWJ
         gcnegnYc2ZI0JGk8B+UzT3El5wpz2cL+HRYqMHt5u7/dxY33VGypIOl5+gxDHk6rqrJD
         1jq0Vf3PNGksOCINd1dkrz07vxGYwmpcP0A4bekQGs4hbeUAA2I4eNZxOvKLAnN9ohJC
         rCfm1zI6/TZMmRuzoPABatTRa/V0jkCjieWaA70GMBjNILnMlXHkthPJNKuoxWgumbcJ
         9m0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431718; x=1798036518;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BM8iFLLAhg/vzZS/NPXzdpxL7Y0pnxop/H9548Pn7Fo=;
        b=ewSAR6zT7etqUgqMJX4J34xpQRhRvOL2YDUqZgT/Z3laBSIOpC7ossyG3czOwmbiXI
         GMG5YJlqSTA1c2XOeZxJ3dy87YHMBxZhMtyoRAwX6ySKVTlWa11Lo8FUY0NW+fCuh/Ih
         zVII1KTrBPxQ72Gxhwu0pqQrvMDn0N5cNMY8hehcUCBO2WpnLrbfpOf3Kl8/FSoLt6wv
         7X4omdMhr+nBNW9Wg3tYiNVBozUHBxNGgbsJ+yFqy/jMavR10Lis68ZY4atbBVBvjYSW
         zbxNuZyMXr9YjP4jDnauzQPaT9UCAG0vGOSnxeu8gS7jCFxG1oGmCg1W2HENVQ7U5vno
         ZyzA==
X-Gm-Message-State: AB4q+uGwAPCUpt+Zhbfl3obr3EmGacTvu5qvTVP+Ut4LzuLbcNfmznKA
	d7PY2mebusuEp11ah1p3mZb5yUl8NxZP/v32it56teETW3m3nYAoWSvrHqxwBHHqGfsCqPTptbL
	PR8Z0qzRkKWGiZFQZlGzWdNdh6T3muhPPQy5frz2Y44DhK0HVPJovNFOTMQ==
X-Gm-Gg: AZFdTZfPa+k+HiSuE+deiiTzKKoVfs7xYDG7mxIkoKO3DbB4AFYgJg9H0EYwCKZI1T6
	ITmrK8zAUk0MCkdZ5S1dFZyX5ruoiWRX/iCu24ooXwudQj2JmE3mW6/40ca6Bc4cXMc+tcp6zW2
	biDn2m2aCtNtrO3p+s90MoopVBhby/FgJKvzWIiBxcPRhqAW+YqdKhhJI6oGvGt/MfNBA3ocSnQ
	P2/nXgaEQ65dStgiHmdoZwQvZh/vPTMlA3BgWmK4HSUBXC4NWdvAis0zXSZKQcy5ngHKPBUZGmS
	+yZUVc1ciYJaxiAhh7TI6vPOO7YxUpDcYp/Egglafz1fdxGSsq0wzXUCbdMG1iTVtMHAER7mnMc
	tzRdryaBfEfxq+Z3gJs88GyVqt2cq+Iw3JxEAuyNhISFuFdpPgqrW6nlILMJC6loJgCASV6aiO8
	GfkaU4+RJrClePp9wISvIYkQS+cCiRDmhzIyK9Mm9a7X/7SntYpC41Yj2MpDJ3oh4ZSRY7IpW3V
	DJ4hXqgmQHDwo2c48ecBaZJoAkA7vPWwQCb3wdcXjCEvuMhVuYde/Oj2nTd8WxxqzaP6td0Ykca
	QP5ZP38CGepaMUg=
X-Received: by 2002:a05:6402:42c2:b0:6ba:3134:8f00 with SMTP id
 4fb4d7f45d1cf-6c960d44e28mr1944412a12.22.1797431716423; Wed, 16 Dec 2026
 06:35:16 -0800 (PST)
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
In-Reply-To: <CAHLUh984ekPUaovVqrUaC7=6Uzf6kbRoYHqf26sj2m6raqGWOQ@mail.gmail.com>
From: Michal Gawronski-Kot <michal@gawronskikot.com>
Date: Wed, 16 Dec 2026 14:35:05 +0000
X-Gm-Features: Aa3M54q78oc_7wy7fqd0C5g9NcSApzQjTNKDSDaQjdWz6YlznCcBz5Ik2AyDjYI
Message-ID: <CAHLUh98X+CsOfJ+GPsPQb_VF8hPyrxfsJUTqQq4J1-SK=rErdQ@mail.gmail.com>
Subject: Re: xhci_hcd: AMD Matisse [1022:149c] dies during S3 suspend entry
 ("not responding to stop endpoint command")
To: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Following up on this: still happening on 7.3.8. That's five deaths so
far on every kernel from 7.3.1 to 7.3.8, nearly always on the first S3
entry after boot (or after rebinding the controller).

Today's occurrence (7.3.8, first suspend after boot):

  PM: suspend entry (deep)
  xhci_hcd 0000:56:00.3: xHCI host not responding to stop endpoint command
  xhci_hcd 0000:56:00.3: xHCI host controller not responding, assume dead
  xhci_hcd 0000:56:00.3: HC died; cleaning up
  xhci_hcd 0000:56:00.3: Refused to change power state from D0 to D3hot

Buses 7/8 stay dead after resume until the controller is unbound and reboun=
d.
I can reproduce it reliably and am happy to run a debug patch or
capture xhci dynamic debug / tracing output during suspend if that
would help. Let me know what you'd like collected.

On Thu, Nov 26, 2026 at 3:43=E2=80=AFPM Michal Gawronski-Kot
<michal@gawronskikot.com> wrote:
>
> Hi,
>
> This looks like the same failure as the AMD Raphael/Granite Ridge [1022:1=
5b8]
> report on linux-usb (Martin Alderson, March-July 2026): the controller ti=
mes out
> a Stop Endpoint command while *entering* S3, is declared dead, and stays =
dead
> across all later resumes until the driver is unbound and rebound. Reporti=
ng it
> because it also hits the older Matisse/Starship CPU-integrated controller=
, and
> here it fails on every suspend I have observed with the controller alive.
>
> Hardware
>   CPU:    AMD Ryzen 7 5800X
>   Board:  Gigabyte X570 AORUS MASTER, BIOS F39g (2025-03-11)
>   xHCI:   56:00.3 [1022:149c] Matisse USB 3.0 Host Controller (buses 7/8)
>   Same device: 56:00.4 [1022:1487] Starship/Matisse HD Audio Controller
>   Parent: 00:08.1 [1022:1484] Starship/Matisse Internal PCIe GPP Bridge
>   Sleep:  S3 (deep)
>
> Kernel
>   Reproduced on 7.3.1 and 7.3.4 (NixOS builds).
>
> Devices on the failing controller
>   8-2    046d:086b Logi 4K Stream Edition (uvc + usb-audio + HID
> consumer control)
>   8-4    05dc:ba08 Lexar Workflow HR2 hub with SD/CF reader modules
> (usb-storage)
>   7-3    unknown low-speed device that fails enumeration with -71 at ever=
y
>          controller start, then stays quiet (bad cable or device)
>
> Log, 7.3.4, first suspend after boot
>   [ 6396.666196] Freezing remaining freezable tasks completed (elapsed
> 2.737 seconds)
>   [ 6396.672080] xhci_hcd 0000:56:00.3: xHCI host not responding to
> stop endpoint command
>   [ 6396.672426] xhci_hcd 0000:56:00.3: xHCI host controller not
> responding, assume dead
>   [ 6396.672876] xhci_hcd 0000:56:00.3: HC died; cleaning up
>   [ 6396.674622] xhci_hcd 0000:56:00.3: Refused to change power state
> from D0 to D3hot
>   [ 6396.674891] ACPI: PM: Preparing to enter system sleep state S3
>   ...
>   (after resume) usb 7-4 / 8-2 / 8-4.* : USB disconnect
>
> Log, 7.3.1, ~6 days uptime. Here (and in the second 7.3.4 failure) the HD=
A
> function on the same device also refused D3hot:
>   [501011.853447] xhci_hcd 0000:56:00.3: xHCI host not responding to
> stop endpoint command
>   [501011.854012] xhci_hcd 0000:56:00.3: xHCI host controller not
> responding, assume dead
>   [501011.854325] xhci_hcd 0000:56:00.3: HC died; cleaning up
>   [501011.854648] xhci_hcd 0000:56:00.3: Refused to change power state
> from D0 to D3hot
>   [501011.854940] snd_hda_intel 0000:56:00.4: Refused to change power
> state from D0 to D3hot
>   [501011.856476] ACPI: PM: Preparing to enter system sleep state S3
>
> Frequency
>   Four occurrences: 2026-11-12 and 2026-11-20 on 7.3.1, twice on 2026-11-=
26
>   on 7.3.4 (first suspend after boot, then again on the first suspend aft=
er
>   rebinding the controller, where the HDA function also refused D3hot).
>   Each one was the first suspend after boot or after rebinding the contro=
ller.
>   I have not seen the controller survive a suspend while live on 7.3.x. O=
nce
>   dead it stays dead, so later suspends tell me nothing. There are no USB
>   errors on that controller before the failing suspend.
>
>   The webcam's microphone is a PipeWire source on this desktop, and its
>   usb-audio interface is opened from time to time ("current rate 16000 is
>   different from the runtime rate 48000"). A transfer in flight at port
>   suspend is therefore plausible, as in the hid-logitech-dj analysis on t=
he
>   Raphael thread. Not yet confirmed by unplugging the webcam.
>
> Side effect on 7.3.4
>   On the first 7.3.4 failure the machine could not be woken by the USB
>   keyboard or mouse, which sit on a different controller (07:00.1, chipse=
t,
>   ACPI BXBR; wakeup enabled along the whole path), so it took the power
>   button. The next suspend, with 56:00.3 already dead (so nothing failed
>   during suspend entry), woke from the mouse normally. USB wake had worke=
d
>   reliably for months before this, and it did not break on the two 7.3.1
>   failures. So the failed suspend entry seems able to break wake from oth=
er
>   controllers too, but not every time.
>
> Recovery
>   echo 0000:56:00.3 > /sys/bus/pci/drivers/xhci_hcd/unbind
>   echo 0000:56:00.3 > /sys/bus/pci/drivers/xhci_hcd/bind
>   Everything re-enumerates normally.
>
> Regression?
>   I don't remember seeing this on 7.2.11 or 7.3.0, but I have not bisecte=
d,
>   and the 7.3.1 stable changelog has no xhci changes.
>
> Happy to test patches, capture xhci dynamic debug or trace events before
> suspend, or try Mathias' debug_hc_died_cmdring_race branch.
>
> Related
>   - linux-usb: "xhci_hcd: AMD Raphael/Granite Ridge USB 2.0 ..." [1022:15=
b8]
>     https://ratatoskr.run/linux-usb/2026/03/8893441/t
>   - bugzilla 221073 (Strix Halo [1022:1587], resume from s2idle; similar =
log,
>     different trigger)
>
> Thanks,
> Michal Gawronski-Kot
