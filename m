Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867108;
	b=IV4O+XLILqTYiM1NPpSx6ZntPavIrZ6I+3i0Ku2mMRevU6iwdtFHXcF5+PNKGB091I5s
	 SMvI1LjVs0PrRRHCOTlwjyNrBrjiuK2Z0mZUuzswtKLXp9vyiPC8AJ5jF+YHlrlkULO5b
	 LC/+JL2g4o+9uHCbKr/M99pygwg0/Rox4TfC/pZxvzp6oFP99VPRZdQN8TIhIFgCB7kvu
	 gvdr2MAYrlyg/cDYu8esz62vQw7MeR6whTLYzf9N4JGJyc9OdhXUCOdpoZjiEWuE6wls+
	 z/TOEW7mME2RFOr5TK6kQ9Q6xfUadN0NAr+N+28MRkwCVAUN04zFvZGsN0sANwR7hkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867108;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=/9+6HkcTvZVUSU6Ri0t3AbKtN0ebcaD2+elO/DsGC8I=;
	b=rR3KPUxPFCdNQgYtqTWtU+BSiIxOCT1ySDE+zOfkWp7Khv7JLhcNxebxS1SIk6ug8CYD
	 n8TObJIt/ueah5aonKUeeTdIoyd3iVTCIv8VyL6J0l/du4mjFXw0EKBc/2hv8528epVj7
	 YIWoyQ04oqO+zn/RX50rn677Vq0T+cCv+mRxXUKQKHAf0fLetx0IuzTdCF0U0RbDN89JN
	 GQztqQVE1O+/D+pqHRb3xHLQN3llVf6XS9lbcTjfeM1jZddM1olIbJBI575KmLrxOhzNG
	 WBL/S5SAF7WQsLfPHZli5A3sJRT4CV7h+5rhB+kHIHJyk6u/Ts/j2STEfaP05+AWwPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32E460A2628
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 15:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E32E460A2628
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so6247225e9.3
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 07:31:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867106; x=1798471906;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/9+6HkcTvZVUSU6Ri0t3AbKtN0ebcaD2+elO/DsGC8I=;
        b=h0u0Y/2p50jjqs33YOzcwdSANOb5y/RBIjqrTyM4Sv0AhOiWhhP7bFT6vEGLNqngXJ
         cyJhpwj5+k10YmqbC89IKe5uf9kYL0s8BJY+Aq4NpPIOdOay4btc6QEFdKCSRhceWu0Q
         3A7aGFFSUy2L27XP3Ti1hLX/0E1npVl0GrQk9GgBHZpnNq8KoaVXFAkuaU8KTCZEYof8
         e3hV/6hc67VpfWzqup9QVyBb8Lv58rQDt1sL0KIKm6AxFqGRDldE3Ny51eBws36lRGe0
         pjEpIX1ovw7datEnZn6iRdrDEcMsW/JpGvrwRHJdujv8YTP0Xt72q0H7E1ifhLTxP7PO
         6ytg==
X-Forwarded-Encrypted: i=1; AL+hErEaER7NSWJxHw2ZSv6mZP3fksBD8PU9TQQ7GHacEYc4kcfAqswQoKGcOT9VbcuHleKd+ICSN5oa21w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGazwHEflSa+vSzoAQ/z9cf37DOBWx8lGCN31uqnF2F+GSIsRvL
	s2N13R+dDNJoDC8H5Gtirwb2BTeqciuXuFdtz41Oa5C7YMX2QcMjTPzF
X-Gm-Gg: AZFdTZfAe12E0vzwXIVNqlj1YMoTArDjUm5/JFLtKhvORIdrFpOBmR0QyNZns9UYXYt
	h1abp2K6pB8enEWXOqeE2yHp1cyo9YDjg2VobPzOPhS1EDwndTKR4tu9wFUtWvspNs2KmzT2/oq
	bIPya/tmFg0QHq6R7iHUdww5M7yFQj08HdJJiOXzpXJrj97x6/NyDe8OAhoWch+ajAgh9zWZZup
	K9J1xqI5jisnzNusRK3e1hTByTAprTS4vPSnaQtxtnEhFI1Q5TvkutGVMcqJ9ESad93HtdJ+LLn
	/KPEs/T05oCtUnhR3tdmECwBcT88D3/sCp89Si0vz+J+k9A/pcNt/COz5NW5UL5TXhd/isXQJas
	FMAu64+LlA+0Rs+CHzFwqrl3IdsnzcdUF82AozyMmVAG76X1ZbBJUAhTv+IMDj+PlY8dj10Cos9
	UJ7cTEyVHzkYuJTRmOALKLuHLtjgS/OY2QHGiaZzNMvX4AQINIxt/KR/r4AGiCo+/CPalwCYETC
	0eB6YBQ79cR4H2ye7pu463Zc756ewV9DmJiPzKiCzYRIuuvDDgPaNm3inIwwF/S4buGrLEY15ec
	fOyqRHheuosQdkPS2Rsx7NKTjru0gpAP8bo4jLefjod6awNwqyWWLlu+zC2E2bQAqRz/MpgAm85
	PK7H0Fz0X0o2DKheDs24lxdqVOcPkv+e4tujb4n4teBzC8qPLaHlmQR+DuGSMOAESXMQbP+s6ev
	ySEvYUEGnR98GOoGIttIaktA==
X-Received: by 2002:a05:600c:4e15:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdb257c95dmr131369845e9.35.1797867106291;
        Mon, 21 Dec 2026 07:31:46 -0800 (PST)
Received: from cachyos.tail5c16e2.ts.net (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm175912415e9.9.2026.12.21.07.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:31:45 -0800 (PST)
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
Subject: [PATCH v10 8/8] Documentation: sound: add the Babyface Pro proprietary-mode design doc
Date: Mon, 21 Dec 2026 16:31:36 +0100
Message-ID: <20261221153136.355620-9-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221153136.355620-1-ismail@ismailbahloul.com>
References: <20261221153136.355620-1-ismail@ismailbahloul.com>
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

A big-picture companion to the patch series, for human reviewers:
why the proprietary mode needs a standalone driver instead of a
snd-usb-audio quirk, the vendor protocol's write-only/no-readback
shape and what that forces onto the driver, the stream session
model, why the mixer state has to be cached and replayed, and why
the driver has to emulate TotalMix's own role for the front panel.

Requested by Takashi Iwai's v4 review: documentation for reviewers,
not restating what the code comments already say inline.

Add the Documentation/sound/cards/babyface-pro.rst pattern to the
MAINTAINERS entry for the driver.

Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
 Documentation/sound/cards/babyface-pro.rst | 228 +++++++++++++++++++++
 Documentation/sound/cards/index.rst        |   1 +
 MAINTAINERS                                |   1 +
 3 files changed, 230 insertions(+)
 create mode 100644 Documentation/sound/cards/babyface-pro.rst

diff --git a/Documentation/sound/cards/babyface-pro.rst b/Documentation/sound/cards/babyface-pro.rst
new file mode 100644
index 000000000..9e1855def
--- /dev/null
+++ b/Documentation/sound/cards/babyface-pro.rst
@@ -0,0 +1,228 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=================================================
+RME Babyface Pro / Pro FS (snd-usb-babyface-pro)
+=================================================
+
+This document describes the design of the ``snd-usb-babyface-pro``
+driver - what problem the driver solves, why it is a standalone
+driver instead of a snd-usb-audio quirk, and the four design
+decisions (protocol shape, stream model, mixer state across re-probes
+and resume, front-panel emulation) that shape most of the code.
+
+Two USB personalities, one device
+==================================
+
+The RME Babyface Pro and Babyface Pro FS present two different USB
+configurations depending on a physical/firmware switch: a
+class-compliant one, already handled by ``snd-usb-audio``, and a
+proprietary one (USB ID ``2a39:3fc0``) that this driver covers.  The
+two hardware models share the same USB ID, ``bcdDevice`` and
+``iProduct`` string shape; nothing in the descriptors tells them
+apart, and the driver runs unmodified on both.
+
+In proprietary mode, interface 5 carries the PCM stream on two
+INTERRUPT endpoints (``0x01`` OUT, ``0x82`` IN) instead of the
+isochronous endpoints the USB Audio Class specifies.  Isochronous
+transfers are rejected there with ``-EINVAL``.  ``snd-usb-audio`` has
+no interrupt-PCM transport, so this mode cannot be a quirk on top of
+it; the driver is standalone and runs its own interrupt URBs.
+
+Why interrupt endpoints and not isochronous is a hardware/firmware
+choice on RME's side, not something this driver can change.  In
+class-compliant mode ``snd-usb-audio`` already drives the device, and
+its mixer quirk (``snd_bbfpro_controls_create()``) exposes the
+crosspoint matrix, the main-out volumes and the input gains and
+switches.  This driver is for the proprietary mode, which adds what
+the class-compliant mode lacks: the hardware DSP EQ, the front-panel
+handling, varispeed and the rest of the routing flags.
+
+The vendor protocol: writes only, no readback
+==============================================
+
+Every mixer and clock function is one of a handful of USB vendor
+control requests (``bmRequestType 0x40``, i.e. host-to-device,
+vendor, device-recipient), each identified by its request number and
+a 16-bit value/index pair - there is no larger command structure.
+The commonly used ones are:
+
+======  ========================================
+0x10    settings word, rate family, stream trigger
+0x12    16-bit crosspoint and output-master writes
+0x14    stream session arm
+0x16    cold-init register clear
+0x17    front-panel + preamp state (read and write)
+0x1a    8-bit gain / output-master writes
+0x1b    varispeed (DDS quad)
+0x1d    stream session start
+======  ========================================
+
+The full register map, decoded from Windows USB captures and
+cross-checked against hardware, lives in the driver's own development
+repository (not shipped in-tree) - the constants and the comments
+next to each vendor write in the source are the authoritative
+in-tree reference.
+
+The one property that shapes the rest of the driver: **almost nothing
+here can be read back**.  The 0x17 request returns the front-panel
+and preamp state, but the crosspoint matrix, the output masters, the
+routing flags and the clock all have to be tracked host-side - the
+device will accept a write blindly and never confirm what it actually
+holds.  Two consequences follow directly from this:
+
+* The ``struct snd_usb_babyface`` device state (see
+  ``babyfacepro.h``) is not a cache in the usual sense of "avoid a
+  slow read" - it is the *only* record of what the hardware should
+  currently hold.  Every mixer control's ``.get`` callback reads this
+  state directly; none of them ever talks to the device.
+
+* A full reset of the device's registers - which the cold init does -
+  has to be followed by writing a complete state back, in the right
+  order, or the card comes back silent or at the wrong levels.  At
+  probe that is the default mixer; at resume it is the cached state,
+  which ``babyface_restore_state()`` and ``bf_state_apply_flags()``
+  replay (see "Mixer state across re-probes and resume" below).
+
+The stream model
+================
+
+Playback and capture share one physical stream: the device only
+advances it while both interrupt endpoints have a pending URB, so the
+IN and OUT URBs are always submitted as a pair, and both directions run
+at one sample rate.  The driver runs one stream *session* for both
+substreams:
+
+* ``hw_params`` counts a substream as a user of the session;
+* ``prepare`` starts the session if it is not running - the rate write,
+  the session trigger pair, the IN/OUT URBs, then the arm - which is
+  what the RME Windows driver sends at a stream start;
+* trigger START/STOP only decides whether the URB handlers move that
+  substream's audio.  The URBs keep running either way, carrying
+  silence while nothing plays, so an xrun restart does not restart the
+  session;
+* ``hw_free`` drops the user, and the last one stops the session.
+
+The device keeps its mixer registers between sessions, so a session
+start writes no mixer state.  A session triggered within about 15 ms of
+the previous one stopping comes up with the outputs silent, so a
+session start waits until 50 ms have passed since the last stop.
+
+Both directions share one clock, so while another application has the
+other direction set up, the rate belongs to it: ``open()`` offers that
+rate alone, and the sound server resamples, rather than the device
+changing rate under a running stream - as with RME's own drivers, which
+grey the sample rate out while a stream runs.  The application that
+holds both directions may change the rate or the buffer size itself, as
+a DAW does from its settings; the direction it left running then stops
+with an xrun and is set up again.
+
+The size of the URBs follows the period the application asks for, so
+the latency follows the application's buffer instead of a fixed queue:
+``hw_params`` splits the period into the fewest URBs of at most
+``frames_per_urb`` frames and at least ``urb_frames_min``, each a whole
+number of the device's IN packets, and keeps two periods' worth in
+flight (at most ``nurbs``).  Periods of 128 and 256 frames are split
+into two URBs with three in flight, one and a half periods, which
+shortens the round trip by half a period; they ran without an xrun at
+48 kHz in soak tests.  The URB handlers copy to and from the ring the
+core allocates at the hardware pointer, without reading the
+application's position, so the ring can also be mapped by the
+application, which JACK requires.
+``runtime->delay`` reports the audio queued in the URBs plus the fixed
+delay of the converters and of the device, per speed, so that an
+application that uses ALSA directly can line up what it records.
+
+The playback handler copies the ring as it is and moves the pointer on
+by the whole URB, so the pointer follows the device even for an
+application that runs the stream free, as dmix does on the hardware PCM
+it opens; an underrun is the PCM core's to detect and report.
+
+Capture exposes the device's twelve input words in the device's own
+order, one channel per word: AN1-4, AS1/2, then ADAT3-8.  AS1/2 is the
+first optical pair, so it carries ADAT 1/2 when the input receives ADAT
+and S/PDIF when it receives S/PDIF.  At 96/192 kHz the frame has fewer
+words and the channels past them read zero.
+
+URB completions run in interrupt context; the work that needs to sleep
+(stopping the session after repeated URB errors) runs from
+``stream_work``.
+
+Mixer state across re-probes and resume
+=======================================
+
+A userspace program can claim the proprietary interface directly
+through ``usbfs`` (``USBDEVFS_DISCONNECT_CLAIM``), as a libusb-based
+mixer does.  That detaches the kernel driver and the ALSA card
+disappears for the duration; when the program releases the interface,
+the driver re-probes.  Sound servers such as PipeWire do not do this:
+they use the ALSA card.  The cold init the probe runs clears the mixer
+registers, and the driver does not carry its cached state across the
+re-probe: alsactl restores the settings stored at the last shutdown
+once the card is registered again, as for any other card.  A resume
+that follows a device reset goes through ``reset_resume`` instead of a
+re-probe, so a reset does not lose the state that way.
+
+A system suspend does lose the registers.  On resume the driver re-runs
+the cold init and replays the in-memory state (masters, crosspoints,
+routing flags, EQ) through the same paths the controls use.  Since
+almost nothing can be read back (see above), that in-memory state is
+still the only record of what the hardware should hold.
+
+The front-panel SELECT selection is the exception: it is not in the
+0x17 readback, so the driver has to be told it once and cannot know
+whether it changed meanwhile.  The driver tracks whether a unit has
+been probed since the module was loaded.  After a boot it takes the
+values alsactl restores; a re-probe of an already-seen unit fails
+them with -EAGAIN and leaves the pairs unknown, because SELECT may
+have been pressed since the last store.  The "Front Panel Selection" controls let
+software correct the selection (see below).
+
+Front-panel emulation: the driver plays TotalMix's role
+==========================================================
+
+The front panel (IN/OUT/SET/MIX/SELECT/DIM buttons, the rotary
+wheel) has no on-device intelligence of its own for turning a wheel
+click into a mixer change - on Windows/Mac, RME's TotalMix
+application polls the same 0x17 status register this driver polls,
+decodes button/wheel deltas, and performs the resulting mixer writes
+itself.  Standalone (no host software) mode exists on the hardware,
+but the proprietary USB mode this driver targets always has a host
+attached, so this driver has to do what TotalMix does: poll 0x17 on
+a delayed work item (``panel_poll_ms`` module parameter, default
+20 ms to match TotalMix's own ~50 Hz), decode the button flash and
+signed wheel delta, and apply the resulting change (an output level
+step, a preamp gain step, a monitoring level step, a phantom toggle)
+to the same cached state the corresponding ALSA control's ``.put``
+uses.  The OUT wheel is the exception in how it writes: the firmware
+already moves an analog output on each click, with its own smoothing,
+so while the wheel turns the driver writes only the digital (16-bit)
+master and sets the analog (8-bit) one 150 ms after the wheel stops,
+which avoids zipper noise.  A DIM press is only counted, for a mixer
+application to act on.  The
+front-panel ALSA
+controls this driver exposes are the read side of this: a way for
+userspace (WirePlumber, TuxMix) to observe what the physical panel is
+doing, not a way to drive the hardware.
+
+Some panel state - which channel SELECT currently has chosen, for
+instance - is not part of the 0x17 readback at all and exists only on
+the device's own internal state machine, which the driver cannot
+read.  The unit keeps one such selection for each IN pair, across IN
+switches and even across a power cycle; its LEDs stay dark until the
+next SELECT press, which only shows the selection again, and later
+presses step it.  The driver follows the presses and exposes the
+selection of each pair as a "Front Panel Selection" control (index 0
+is Ch 1/2), so that alsactl keeps it across boots like any other
+mixer setting.  It cannot know what the unit holds before it has been
+told once, so a pair starts out unknown, and SET and the wheel then do
+nothing instead of acting on a channel that may not be the lit one;
+setting the control to what the LEDs show for the pair tells it.  The
+values alsactl restores right after a probe are the ones of its last
+store: after a boot that is the newest record there is, but a re-probe
+of a unit already seen may follow SELECT presses made since, so the
+driver fails those writes with -EAGAIN then and leaves the pairs
+unknown.  The stored
+values can be wrong only if the selection was changed while the driver
+was not running (the unit used on its own, or with another host).  The relevant code
+comments (``babyface_panel_start()``, the ``panel_select_armed``
+handling in ``bf_panel_tick()``) explain the details.
diff --git a/Documentation/sound/cards/index.rst b/Documentation/sound/cards/index.rst
index e68bbb13c..31051b7a4 100644
--- a/Documentation/sound/cards/index.rst
+++ b/Documentation/sound/cards/index.rst
@@ -12,6 +12,7 @@ Card-Specific Information
    emu10k1-jack
    via82xx-mixer
    audiophile-usb
+   babyface-pro
    mixart
    bt87x
    maya44
diff --git a/MAINTAINERS b/MAINTAINERS
index 7ebfaadba..601a69ba2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24325,6 +24325,7 @@ RME BABYFACE PRO DRIVER (PROPRIETARY MODE)
 M:	Ismaïl Bahloul <ismail@ismailbahloul.com>
 L:	linux-sound@vger.kernel.org
 S:	Maintained
+F:	Documentation/sound/cards/babyface-pro.rst
 F:	sound/usb/babyfacepro/
 
 RNBD BLOCK DRIVERS
-- 
2.56.1

