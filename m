Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867100;
	b=5hG4zW41VLYzo/ai+xSZK43kovcPmkdgq3/EQL6yhuoQYkjhBPda3sGO2ceCMr6TDWcV
	 rZZVoNuwne8jzRlyXHtBF++lKbScDGni1C/2wAOLu4eZU58uGpdZRanC9SAAYiXioIDjW
	 6PzxfBEEj8fmCd5U9KtqCNG2cJ6sAWkb99d7azowyM054FxcsgNmcL0HZ9yTCCYkMPWyc
	 3w7Z3RjFGzan1qPJOiDv4n9jDJDcj/yk8/INmqZZHNJaXb+3//x9x+o1jrxwdil+WL6Zc
	 IMRVulUySSnaG1jy929RWH2i4TOtD/B8IkBmr6NsXafvWyqqpJbLM2eMQBbNKUtTD3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867100;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
	b=RGx12NDnT1jEkUnxxlHf1L/r23Ttf9iF6aRKJXfAZ0K/FQRQSF6MetkJWMPnSeI9WaGk
	 yFGP6VaK5rHJVEts6iCDvKGYdAean0BOHBqxbM7f2vTAq2vY2g9TaVgSaNgKP52UZEAXu
	 RBr/Rw4xWQwoakldNwYAqyemTGHgjXjrE0qV0oQ7AVfZU5dKikeb4vtuOZszZhgxLfaTL
	 LHXc2nPH4ZGoLM1W9Fhkuq4z60ZiTLa9BC76Pr+zwl61rjJIX5UNefNKxGgazQ2NgJi3g
	 KfZ+VCLkN328FeLLOZp+7W5nfygbfm2MyufrFwDSxacZ49JOc3AOvJVJ9fX9eWU1Bfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E23606A336
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E23606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso864628f8f.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 07:31:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867099; x=1798471899;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lBu+37zkweu8haJ1n4OCcoBDsvmrk15rz/gtwtz5cYQ=;
        b=oGEE0+ZGviN/LKyFuOVeqeRkcHbsVUzbWxQ/7OrUWG1g8umyLgIKkXvp7Wo++xbAtX
         mwp5FVq+o1ilPJUI+4uzopAofLwGWSyj7smp5tGEf9aA34bLzz3HlrvDSPbrQhE+eXpp
         ZS6xoueI9MzoH1vSJwP3KCHrzUyjYtrPp99lNAEJ1yyV/ayYb4nlJIlARyIzjguYnneR
         s40ecKYm4FAZQCJJhOKvi/vjP71yjESnTWOA5KWuSeJouh0hk4iuTueBv6wChd/jVZkk
         3LJV3TziPOTLb3uGI9U4E/sty6m3VfMCnFQNTaH58QREudWrKvadHePk/EKUbi3dAv5J
         qnWg==
X-Forwarded-Encrypted: i=1; AL+hErEyQiyTqKcvxuoOzxhJM2A5sIxn2cgL+0aCJYAnnhugJXZLgP3Rt4Z4UGgy1tQlDw2RYhVKCl7J/pE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7royKfSdWyKg4QFUWaXwwM5qS3qfCtBE6dki8zWHoG8Ijslk1
	IWwmVhDg1NBB3upEhs8S8okNQSZVgkLCU9al8f4DVWqK/kgqq6KpGMXf
X-Gm-Gg: AZFdTZdJBtk+TEYnfJcHmLAtjnBYa6lI8QPuvjLcbUAdPTOhvREC0xvBlYp7vYOo1Bz
	8teoOJcuGy9b+AsQ9bnZzzqI9unTGFhJ5AN+27zgp7AApVL2rXM72SJwGYbOLcNy6fomT06/F6D
	8SHudmGQf41REIWABfFc71A+23s5aoGkZIf1Ti8kn80aFt9lw42CTkWzRo8aHWysbVUiDUf0fzZ
	NRW/xBlmFxSmzUUpo9WJfMZxXamSb+kePpc3Cz984urJm6bgnECRd04mQy+IWyro5IJwKCxv+v+
	qFjiC1tX/8qdedW8Cs0dKQWMCPFbOYFPVxQHsOYSwB5nBqbpj0uC9f1WXwzVTtC+uFLy8Mn6Qxo
	qhK5dFfSX/6+tBQavqFtvNny9zHnhechgndsALGGl7PPGQ+z0vo9hn/YHmQ2iqJD1yAfL04bWpv
	Pu3LKOfB7eotDz1b2ye8+v9ppzqqwk+kX2gJvJ7u0iAhFOTazjWDqwwkl4RndV4PoWJoZHC77Ku
	0JId95AkK6eHO4LeAYfuoNCXWab5lz6pV+G0OvQxVt/0Rzn3/bn3Yd/Ekjwv2eGsONc9piTLLNU
	/Y66HS5jzdHSo5C5sMEKcoYCK8MufvFkeN+PeBWHJvEpcgjgPc6ENyug7sgtLuk0rcgHwArTDI5
	O/n3t/ksUWuAMghS/w46KCYS4nW5pmcgmo7pkCEAhIuYz0K//mF1RzMScdXCnzcaXA1s0V2lw+P
	LUaxFhL1VFp/kvonaXIaV7WQ==
X-Received: by 2002:a05:600c:8411:b0:4bd:cc48:2506 with SMTP id 5b1f17b1804b1-4bdcc482724mr18598735e9.15.1797867098554;
        Mon, 21 Dec 2026 07:31:38 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:37 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.com,
	perex@perex.cz,
	linux-usb@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	ismail@ismailbahloul.com
Subject: [PATCH v10 0/8] ALSA: usb: RME Babyface Pro (proprietary mode) driver
Date: Mon, 21 Dec 2026 16:31:28 +0100
Message-ID: <20261221153136.355620-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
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
Content-Transfer-Encoding: 8bit

ALSA: usb: add a driver for the RME Babyface Pro / Pro FS in its
proprietary USB mode, as a standalone driver modelled on the
interrupt-streaming design of snd-usb-caiaq: PCM streaming on the
interrupt endpoints of interface 5, the cached-state mixer surface,
the front-panel poll and the hardware DSP EQ.

v10 is the v9 series re-cut patch by patch for the v9 review.  The
fixes reported there are folded into the patch that owns the code,
so each intermediate state is the v10 code for that patch, not a
v9 state with a fix-up patch on top:

* core (1): a URB refused with -EPERM by a racing kill is the stop,
  not a stream error; a failed probe returns interface 5 to alt 0;
  include guard; the 128/256-frame periods split into two URBs with
  one and a half periods in flight; the handlers copy at the
  hardware pointer without reading the application's position.
* masters and crosspoints (2): one bf_master_write() helper for
  the four master registers, and a failed write puts the cached
  level back; file-local helpers are static and their prototypes
  are gone; the cached controls' get callbacks take the mutex; the
  cross-register clear is dropped (the crosspoint write already
  sets those registers); the crosspoint controls are named with
  their destination ("PB1 to AN1/2 Playback Volume").
* preamp (3), routing flags (4): the get callbacks take the mutex;
  DIM step 0 stays muted; DIM goes through bf_master_write(), so
  the resume replay applies it from the first master write; there
  is no stereo-split control (it changed nothing in the hardware:
  TotalMix FX writes nothing for a split either).
* suspend/resume (5): the masters are replayed with DIM applied
  and without the cross-register clear after the crosspoints.
* front panel (6): byte2 with bit 7 is the OUT counter, also past
  0x9f, never an IN position; SET toggles 48V in IN mode only; a
  SELECT release, an IN-pair switch or an output switch in the
  same poll as a wheel click drops the click; the wheel and SET
  helpers lock before reading the selection and the MIX enter/exit
  writes go under the mutex; the OUT resync tests the dimmed level
  against the 8-bit floor; the fast-poll and alsactl-restore
  windows cannot reopen after a 32-bit jiffies wrap; the urb_split
  test knob is gone (it is in no patch of this series); the "Front
  Panel Button" control is enumerated (None/IN/SET/MIX/OUT/SELECT/
  DIM); "Front Panel Selection" writes in the re-probe restore
  window fail with -EAGAIN instead of being silently dropped.
* DSP EQ (7): no left shift of a negative value in bf_exp2(); the
  cascaded shared gain saturates; 0 Hz is an inactive band and a
  band past Nyquist at 32 kHz is held below it; a failed EQ upload
  after a rate change is retried at the next hw_params instead of
  failing a stream that has already been re-pointed;
  bf_eq_band_words() is static.
* documentation (8): the design doc with the review corrections
  (caiaq, the class-compliant mixer quirk, PipeWire versus usbfs,
  the URB sizing, the hardware-pointer copies, the OUT wheel) and
  the MAINTAINERS file pattern for it.  Disconnect sets ->shutdown
  under the mutex throughout (patches 1-4 and 7).

Previous version: https://lore.kernel.org/r/20261209172901.61994-1-ismail@ismailbahloul.com/

Testing:

* Hardware, Babyface Pro FS unit (firmware 322), module built
  from the final series state against the running kernel's
  headers: tools/kernel/regress.sh --dur 1 --mixer-restore
  --disconnect-test passes 41/41 (full-duplex sweep, 9 rates x
  4 periods, no xruns; runtime period renegotiation; start/stop
  stress; mixer cache restore across unbind/rebind; disconnect
  mid-stream and rebind). 21 Dec 2026.
* Each patch of the series checked out in turn and built
  in-tree on the base commit (x86_64 defconfig,
  CONFIG_SND_USB_BABYFACE_PRO=m, clang, W=1): clean, no
  warnings. The seven code states also compile clean with W=1
  as external modules. Sparse is clean on the final state, and
  the final state builds for i386.
* The series applies cleanly with git am on the base commit,
  and the resulting babyfacepro.c/.h/-ctl.c are byte-identical
  to the development-tree code they were cut from.
* scripts/checkpatch.pl --strict: clean except the known false
  positives noted in patch 7 ('ang', BIT()) and patch 2's
  MAINTAINERS warning, which is series context (the entry is in
  patch 1). The documentation was not rendered (no sphinx on
  the test machine).

Not exercised on hardware in this run: S3 suspend/resume and
the front-panel gestures (wheel, SET, SELECT), which keep their
v9 validation from the development tree.

The resulting code is the development tree's final state; the
v10 changes above are folded into the patches that own them, so
the hardware run covers the series as sent.

Ismaïl Bahloul (8):
  ALSA: usb: add RME Babyface Pro driver core (probe, PCM stream)
  ALSA: usb: babyfacepro: add output masters and crosspoint routing
  ALSA: usb: babyfacepro: add mic preamp, phantom/pad and input trim
  ALSA: usb: babyfacepro: add routing flags and varispeed pitch
  ALSA: usb: babyfacepro: add S3 suspend/resume
  ALSA: usb: babyfacepro: add the front-panel poll and controls
  ALSA: usb: babyfacepro: add the hardware DSP EQ
  Documentation: sound: add the Babyface Pro proprietary-mode design doc

 Documentation/sound/cards/babyface-pro.rst |  228 ++
 Documentation/sound/cards/index.rst        |    1 +
 MAINTAINERS                                |    7 +
 sound/usb/Kconfig                          |   17 +
 sound/usb/Makefile                         |    2 +-
 sound/usb/babyfacepro/Makefile             |    4 +
 sound/usb/babyfacepro/babyfacepro-ctl.c    | 4102 ++++++++++++++++++++
 sound/usb/babyfacepro/babyfacepro.c        | 2085 ++++++++++
 sound/usb/babyfacepro/babyfacepro.h        |  569 +++
 9 files changed, 7014 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst
 create mode 100644 sound/usb/babyfacepro/Makefile
 create mode 100644 sound/usb/babyfacepro/babyfacepro-ctl.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.c
 create mode 100644 sound/usb/babyfacepro/babyfacepro.h

base-commit: 07538242a33fe14b159cf484896eaca7558173a7
-- 
2.56.1

