Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962256;
	b=ReA4XPoFCL62Koxp16kcsLfktmzJTrbdQayf2VKL5m87sSDL/+pJrBNwq5ryJXiXszaf
	 kxL3OCgDd/Qh8SZRkq6S74jpgwZ9G5Vdgp5mh65f7nNd2xBMzIAf9nZuFwkEQLYokWgCF
	 vjFGMCuGxdYG0cYAF7To1/RQtlTCgo/J3kEKlQkoYYCypW6M+hCB+nt30l8fAc0JYM4B0
	 5udRL93NySCgpewA9hm13gG5zuprPzDa1lwWyFwunE5ovTHQPw3j/GScS2kdy42kB9j95
	 kwRj1uluj2HTB5mJk8Sm/W7r9+rfg0eZWHJwL+TchWDHr8eucAIID8thqtLs15ls+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K9l+zVihrIw5sPLl7zF6YF/gx/ECxnq5FifiA5m79K0=;
	b=oj+fElgEBcJXhkP8Ync+mIMDLA+MJqojXkaRskle0F8BQNBFMBICUWl5xugcwGN9g02g
	 hqLfEncNoWiWwp9WHQCG7mMKtQ7AqeUQH43CEXZ1q2qF6U98gqrc4cGFhV6NMqmSRSdtV
	 YH9BKPTaCXNPbcitIF5QUWvqmZqkrhFpAviN2hcDpXQcr5hc4MvkF5cohGIhhf1L3nXYN
	 F9JnjVrOUrL2WxmMNRPk1OSq7JF7AG8gKpsQuFlJuudMgFCnra07rgPGqkE8NmVSeiDjD
	 FdDftM8Hch0xOR1Cdya5jJdZLp6+irT6jBJB7HgrhSM685VkQ61lt2rBjZgD9ykz/6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LE+cLPQ9;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9C5606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 17:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LE+cLPQ9
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so862194f8f.2
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 09:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962254; x=1798567054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K9l+zVihrIw5sPLl7zF6YF/gx/ECxnq5FifiA5m79K0=;
        b=LE+cLPQ94sEVSM/Hlt7qT1gwF+DtrOw533rjlIU95qO9udjI/uMPsa/A4ptvZXAMqB
         IJP6ac+3UwWcVVhzin6YxztCxI/JmZowxw2q4OMsfoFInNnIH4x7z25Z3bbVxNHHpbh7
         vZqXtGE/rq43Q5RakCVj1kDDq9xVyGUMPGVGcsjK3jd1l+ODPuj0scvjXp8gFzGjNrou
         ulFI3tJrr7sXtA/rDXJDkCxZ58dGkEappDKjSavy4WJqvjPGpW9TtD77k2xZceEoYFTT
         W9Bqb/+MgFeUVRZHTDMerbhEdOMz1WTLJdxMsKS2/X3tZTIfN9YH5NlNAk3IdKtT/jd+
         xWvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962254; x=1798567054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K9l+zVihrIw5sPLl7zF6YF/gx/ECxnq5FifiA5m79K0=;
        b=B5TTOwVfBS8zgj3lKpowGwDc2RWT7eMvyg5oaaFy/zYR+rUHPrwTe0gk1gvtDTUclC
         vZjR24rPJch3IJ2UvEOT/YRoUUyKnGClOGGdOJtGXSB7hXYnUZqVBsQKNWTJBcZyKjLc
         iXdULeYzQLSNsPxoKx+WVB4BgahufSjL3U1OPQJROb/HkgKSU9EfMesOPiedFx/zjpDn
         grJ9DXqLM0IccUx8YWM30owxwOTJPG4bkMD9y4YpWxGBRXkGh7Q3F9J0fGyrUrBAXnJ5
         64fPbbNphqsGLcecc0HREpxo6IJ80l0IBm6Ya4F9VLdZFSxlNmUR1LuYh7k4hz5lNFym
         GH/w==
X-Forwarded-Encrypted: i=1; AL+hErFrXamL3024vulBq+8KmuBD0ycLYUXpiXy4b5JCtn/3L9a/I9Caivx+HwGO8DnCuAEK0tHNDsy6fkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjIK2kkMekGCP1XbkttXGe0t1xIYUl2hns/Z6gL1jz5LFezlEB
	GRsQvXbhhpWUksK4T7jOLW8+L2VdiYwCq+ydqGoFOiSKRdOCc4wmCqpA
X-Gm-Gg: AZFdTZfcmAjzmGuFcoFJb35IBMKuat8IOX1GglHdKkM0THhrRAA6+awkNst0evDEto1
	EdRDnRopEsNxdIM81AyB286OCamWocHm+DmKHbz+nbh25PSMVm1Zcj3Fiaqki5aMprm4M5xYsOA
	fQ17JGgtaYWbzXxPg5KBhlyCrRFFCOKWiGiUS0nDGACklBX/R38h5FylhF4KN/MusRg2ISiDmEZ
	knKt/oENAeIicjTNdS7r96+WNG3OJsH82zuJAMcCUBNHSCmcDTuqKpvANEd3RvjbQrd6xdzvvwS
	d6U4Xu3i+tz9BG91eCad6jJYQbIk4oiOdYAUEeUvQkwM1vnc2BZbtVg2dh+pxFqmKYeRpMcQG3E
	alybmOuCvllVQ6ThpMzAdIAMPa+6MV7AjpkcAkrcjNrFO83qCBKzmwh6CmbC6iHFBScC7npeT0g
	sLnxluTktDwHLZC4jOcanWVVBsbDS4pPOz8HYFbxddSGAr9yScx1KCJacSgRM/YTFwNVjf0KVJ5
	p7oPF294hEdpbSaXeimg9aEGgwiJcaP5WAJxWglw+8Q/ww9gEn1wip0T2QbWv9wRexoe+Tl5Wjz
	WbbMIxWOXSWp2ikK6DpEKql7Y/4JtxnFHRTLMPzPcYehSQWIljWA1o9aRxuQB+bcHG+ICboUNT0
	MTBlfUYoa6HP6GYfRFCXVgl0o/hk0U7130lJYXg1S2uqvNHBWEarQihWaDkSLzVkGtH/ScV05pH
	tlUVrLxzQiW5SMR10j9g+C3dcCZY7zWJvnpLjdbyqZbnBV98Y2RKf31cA77+SC
X-Received: by 2002:a05:6000:4504:b0:4ee:5149:852f with SMTP id ffacd0b85a97d-4f005e129e3mr3820591f8f.9.1797962254335;
        Tue, 22 Dec 2026 09:57:34 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:33 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 0/7] USB: serial: ch341: fix character loss at high line speeds
Date: Tue, 22 Dec 2026 18:57:25 +0100
Message-ID: <20261222175732.58496-1-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The CH340 has 32-byte bulk endpoints and with the two read urbs used by
the generic implementation it loses characters at 921600 baud as soon as
completion of the read urbs is delayed by more than about 0.7 ms. Two
endpoint-sized urbs, 64 bytes, are far less than what other drivers keep
queued: 1 KiB or more for cdc-acm, 1 KiB for ftdi_sio and 512 bytes for
cp210x and pl2303.

Willy's earlier fix, which used 512-byte buffers, had to be reverted as
these devices do not send zero-length packets [1]. This series instead
lets drivers use more read urbs and makes ch341 use 32 endpoint-sized
ones, 1 KiB in all, each still completing with every packet. WCH's own
out-of-tree driver [2] also reads in endpoint-sized urbs, four of them.
So that closing a port and suspending the device do not get much slower
with 32 urbs, the series first adds helpers to usbcore that stop several
urbs together, and uses them in usb-serial and in cdc-acm, which gets
faster too. It also stops ch341 from logging the -EPERM that
resubmitting its interrupt urb gets while the urb is being killed,
which I saw more often with 32 read urbs.

I found this on a Raspberry Pi 4 (6.18.50) recording ESP32 boards at
921600 baud, and reproduced it on an x86 laptop (Ubuntu's 7.0 kernel),
both with the in-tree xhci-hcd, by creating and removing Docker networks
and containers in a loop; on x86 the largest gaps correspond to about
7 ms of data. Lines lost by a CH340 receiving 24-byte lines, per device
and run (about 220 seconds on the Pi, with two CH340 devices in each run
and two runs with 32 urbs, and 180 seconds on x86):

                    stock      16 urbs    32 urbs
  RPi 4, 921600     392, 398   -          0, 0, 0, 0
  x86, 921600       436, 335   13, 6      0, 0
  x86, 1500000      703, 681   237, 279   0, 0, 0

With continuous iperf3 traffic through the bridge instead, x86 at
1500000 baud lost 74 to 127 lines per run with the stock driver and
nothing in three runs with 32 urbs. 1 KiB lasts about 7 ms at that rate,
so there is little margin left there. No read urb completed with -EPIPE
in these runs, so this is unrelated to the stalls reported in [3].

Bursts of 32 to 128 bytes followed by a pause were held back for 200 to
800 ms with 512-byte buffers, while this series delivered every burst as
quickly as the stock driver.

Hardware flow control is not an option on these boards either: the
CH340 is soldered on, and its RTS output drives the ESP32's reset
through the auto-reset circuit, so with CRTSCTS set on a LOLIN32 the
board was held in reset.

With the series, drivers/usb/core, class and serial build with W=1 for
x86_64 and i386 without warnings. The loss measurements above ran with
patches 5 and 7 applied to the 6.18.50 (Pi) and 7.0 (x86) kernels. The
close and suspend times in the descriptions of patches 3 and 4 were
measured with v3 on 7.0 (x86) and 6.18.66 (Allwinner A20), with the
usbcore helpers copied into the modules, as usbcore is built in on these
machines (unlinking with usb_unlink_urb(), as usb_hcd_unlink_urb() is
not exported). The "32, one by one" column of patch 4 was measured with
v1.

I also booted usb-next itself on the x86 laptop (Intel xHCI), with
Ubuntu's configuration trimmed by localmodconfig, so that the helpers
ran from usbcore: without the series, v4 and v5, on 21 December. For
the idle closes the ESP32 behind the CH340 was held in its ROM download
mode, which sends nothing; otherwise it sent a counter at 921600 baud,
and the test read it for 0.3 s before each close. Median time in ms
spent in usb_serial_generic_close() and acm_port_shutdown() over 60
closes, traced with function_graph and only the measured function in
set_ftrace_filter, and in usb_dev_suspend() over 10 suspends (s2idle,
pm_print_times) with both ports open and the CH340 receiving:

                          stock   v4     v5
  close, CH340 idle       0.33    0.26   0.26
  close, CH340 receiving  0.18    0.10   0.10
  close, ESP32-C3         1.97    0.37   0.33
  suspend, CH340          0.24    0.27   0.30
  suspend, ESP32-C3       1.76    0.24   0.20

With v5, usb_hcd_unlink_urbs(), which searches the endpoint queue and
unlinks the 32 read urbs of the idle CH340, took 0.18 and 0.13 ms
(medians of two rounds of 30 idle closes), and the whole usb_kill_urbs()
0.25 ms. In the table above, the idle CH340 closes no slower with 32
urbs than with the stock driver's two (0.26 against 0.33 ms), and
searching the endpoint queue costs nothing I can see next to v4, which
unlinks without searching it (0.26 ms with both). The CH340's suspends
took 0.10 to 0.88 ms over the three boots, so 10 per kernel are too few
to tell 0.24, 0.27 and 0.30 ms apart.

The xHCI close rows of patch 4 were measured again on 22 December, on
7.0 with Ubuntu's modules and the module builds of v1 and v3, and
traced as for the table above. In v4 they had been traced with
function_graph hooking every function, as had the closes in the table
I sent with v4. With 32 urbs stopped together that adds about 1 ms to
an idle close: on the v5 boot above, two rounds of 30 idle closes
traced that way had medians of 1.01 and 1.47 ms, against 0.25 and
0.27 ms in two other rounds traced as for the table. So in v4 both
patch 4 and my letter showed a CH340 closing slower with 32 urbs
stopped together than with two ("about 1 ms instead of 0.3 ms", as I
wrote then); it does not. The other times in patches 3 and 4 were
taken with ktime in the modules or with pm_print_times. In the table
I sent with v4 the ESP32 also kept sending during the idle closes, so
that row was not really idle.

There were no kernel warnings, and the CH340 kept receiving through the
suspends without read errors, on the three usb-next boots above and on
five more (stock once, v4 and v5 twice each) on 20 and 21 December.
Of the 60 closes while receiving on each boot, ch341 logged

  ch341_read_int_callback - usb_submit_urb failed: -1

in 2 and none on the two boots without the series, and in 12, 1 and
none on the three of v4, the first of which also logged it once during
the suspends; patch 6 stops logging it. The 2, 12 and 1 were on the
stock and v4 boots among the five more, whose closes were traced with
every function hooked; the boots in the table above logged none. In
QEMU, with nothing traced, usb-next without the series logged it in
3 of the 5 runs of the stty test below.

The series also ran in QEMU, built from usb-next with KASAN, lockdep and
DEBUG_ATOMIC_SLEEP, with the same CH340 and ESP32-C3 passed through
behind emulated xHCI and UHCI controllers. With v5, opening and closing
both ports, closing while receiving, runtime suspend and disconnecting
with the ports open gave no warnings in 5 runs; a sixth hung in stty
after its idle opens and closes (see below). 8 runs that deauthorize and
reauthorize both devices through sysfs with their ports open five times
each gave no warnings either, and all 40 of those disconnects went
through. Earlier versions gave no warnings in 36 such runs and 26
shorter ones. Deauthorizing the CH340 while it was receiving logged
"usb_submit_urb failed: -2" up to eight times in a run, for urbs
resubmitted after the endpoint had been disabled, as earlier versions
did.

Behind the emulated xHCI, each run in which the CH340 kept receiving
at 921600 baud also logged xhci_hcd's "Event dma ... for ep 4
comp_code 1 not part of TD at ... - ..., missed 15", 34 to 51 times in
each of the seven such runs with v5 that completed: five of the order
test below and two of the six runs above. All 306 were for the CH340's
bulk-in endpoint, all but one with comp_code 1, and 278 had missed 15
or 16 (at most 23). Every version I ran there logged it, v1 too, which
only added the urbs, while 5 runs of an stty test without the series
never did, nor did the laptop's Intel xHCI with any of the kernels. I
have not looked into it further.

An stty sometimes did not return, with and without the series; where I
have a stack, it was waiting in set_termios() for output to drain.
Without the series, that happened in 2 of 5 runs of an stty test: at
the first stty after boot, before the port had ever been closed, and at
the first one after 20 opens and closes. With v5, it happened at the
same two places in 2 of the 15 runs that use stty: in a ninth run of
the order test below, which therefore recorded no closes, and in the
sixth run above. So I don't think it is related.

To check the unlink order, I added tracing (not part of the series) and
recorded 297 closes of the CH340 in 8 runs with v5: after reading,
after 1.5 s without reading followed by a read, and after 1.5 s without
reading. None of these runs gave warnings. ch341 does not implement
throttle, so its read urbs kept being resubmitted in all of them; I
have not tested the order after a throttle. Each time the read urbs on
the endpoint queue were unlinked from the last one to the first, none
was unlinked twice, and usb_hcd_unlink_urbs() never had to wait. Urbs
in use that had already left the queue to be given back were passed
to usb_hcd_unlink_urb() first, as the urbs of host controller drivers
that keep no queue are, and it returned -EIDRM for each: 26 in 13 of
the 175 closes behind xHCI and 9 in 9 of the 122 behind UHCI. The queue
was in array order in none of the closes, so the reverse array order of
v4 would have been wrong in all of them. Earlier drafts of v5 unlinked
in the same order in 1027 closes in 27 runs.

Patches 3 and 4 use the helpers added by patch 2, so the series needs
to go through one tree, or patches 1 to 3 (usbcore and cdc-acm) first.
Patch 6 does not depend on the others. The series is based on usb-next
of the usb-serial tree.

Changes in v5
 - Unlink the urbs on each endpoint starting from the one submitted
   last (patch 2), as Alan asked [12], taking the order from the
   endpoint's queue in usbcore rather than from a new argument; Alan
   said either way would be acceptable [13]. The callers need not track
   the order, and it holds after a throttle, when usb-serial and
   cdc-acm resubmit the free read urbs from the first one in the array.
   hcd_urb_list_lock is not held while an urb is unlinked, so the queue
   is searched again for each urb. vhci_hcd returns -EIDRM, without
   marking the urb as unlinked, for an urb whose data it is still
   receiving before it takes the urb off the queue and gives it back.
   Such an urb is waited for before the next search, which would
   otherwise find it again. I found this by reading vhci_hcd and have
   not tested it. For that wait, usb_wait_urb_idle() is now declared in
   hcd.h for usbcore; it is still not exported.
 - The urbs that are in use but not on an endpoint queue, as with
   xen-hcd and oxu210hp-hcd, are unlinked first, from the last one in
   the array to the first. An urb that the search unlinks later is then
   not unlinked a second time once it has left its queue to be given
   back. Whether an urb is queued is found by searching its endpoint's
   queue, as urb->unlinked may still hold the status of the last
   giveback and urb->urb_list belongs to the urb's current owner while
   it is not queued.
 - Say "host controller driver" and that the unlinks can be handled
   together, as Michal suggested [14], in patches 2 to 4.
 - Kill the read urbs together also when submitting them fails
   (patch 4), as sashiko pointed out on patch 5 [15].
 - Say in patches 3 and 4 that their "after" and "32, together"
   columns were measured with an earlier version of the helpers, which
   unlinked the urbs in array order.
 - Correct the median close time on xHCI without patch 3 from 1.6 to
   1.5 ms; 1.547 ms had been rounded twice.
 - Measure the xHCI close rows of patch 4 again with only
   usb_serial_generic_close() traced (see above), and say how each
   row was measured.
 - Give the maximum of num_read_urbs in its kernel-doc, and say in the
   description that registering a driver that asks for more than 32
   read urbs fails with a warning, as it already did in v4 (patch 5).
 - New patch 6: do not log the -EPERM that ch341 gets when it resubmits
   its interrupt urb while the urb is being killed or poisoned.
 - Say in patch 7 that on OHCI the host controller reports completed
   transfers once per 1 ms frame (v4 said it gives back completed
   urbs), and that an AI assistant helped track down the cause.
 - Patch 1 is unchanged.

Changes in v4 (patch numbers of v4)
 - Move the wait of usb_kill_urb() and usb_poison_urb() into a helper,
   usb_wait_urb_idle() (new patch 1), as Oliver suggested [8]. It is
   static; I can export it if drivers should have it.
 - Unlink the urbs from the last one in the array to the first, as
   usb_kill_anchored_urbs() does, as Alan asked [9]. The kernel-doc
   says that this is exact only if the urbs were submitted in array
   order, which Alan agreed to [10].
 - Wait for the urbs with that helper instead of calling usb_kill_urb()
   for each, which unlinked them a second time, as sashiko pointed
   out [11].
 - Patches 3 to 6 are unchanged.

Changes in v3 (patch numbers of v3)
 - Add usb_kill_urbs() and usb_poison_urbs() to usbcore, which block and
   unlink all urbs of an array before waiting for each (new patch 1), as
   Oliver suggested [5]. They unlink with -ENOENT, as usb_kill_urb()
   does, so completion handlers see the same status. Blocking first also
   closes the window sashiko pointed out on v2 [6], which I could not
   make show up in a measurement.
 - Use them for the 16 read urbs of cdc-acm (new patch 2), as Oliver
   asked [7]. Closing an ESP32-C3's USB-Serial/JTAG port now spends
   2.0 ms instead of 17.0 ms stopping urbs on OHCI, and 0.37 ms instead
   of 1.5 ms on xHCI.
 - Use them in usb-serial (patch 3) instead of the open-coded loops of
   v2's patch 2, with numbers that include closes while receiving.
 - The description of patch 5 adds that on OHCI the stock driver cannot
   receive more than 64 kB/s, less than a continuous stream at 921600
   baud.
 - Patch 4 is unchanged.

Changes in v2 (patch numbers of v2)
 - Unlink the read urbs before killing or poisoning them (new patch 2).
   Sashiko asked on v1 whether 32 read urbs make close and suspend
   slower [4]. They do, as each urb is cancelled and waited for in
   turn; patch 4 of this series has the times.
 - Patches 1 and 3 are unchanged.

v4: https://lore.kernel.org/all/20261211163351.63686-1-ms1qaz@gmail.com/
v3: https://lore.kernel.org/all/20261208160626.17200-1-ms1qaz@gmail.com/
v2: https://lore.kernel.org/all/20261207194052.24897-1-ms1qaz@gmail.com/
v1: https://lore.kernel.org/all/20261206001844.14858-1-ms1qaz@gmail.com/

I used an AI assistant (Claude) to help track the problem down and to
draft the patches, their descriptions and this letter. I've reviewed
all of it and tested the patches myself.

[1] https://lore.kernel.org/all/20210824121926.19311-1-johan@kernel.org/
[2] https://github.com/WCHSoftGroup/ch341ser_linux
[3] https://lore.kernel.org/all/CA+ycdsQ-k3ZnN9t9x4AeVRPgmT2eFWkOzHVChbaPY0ogJEcO6A@mail.gmail.com/
[4] https://lore.kernel.org/all/20261206001844.14858-3-ms1qaz@gmail.com/T/#u
[5] https://lore.kernel.org/all/e6c831b7-f297-4548-bdec-8771a97d173f@suse.com/
[6] https://lore.kernel.org/all/20261207194052.24897-3-ms1qaz@gmail.com/T/#u
[7] https://lore.kernel.org/all/b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com/
[8] https://lore.kernel.org/all/a784585a-c166-4c52-b934-d39315d94ab1@suse.com/
[9] https://lore.kernel.org/all/981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu/
[10] https://lore.kernel.org/all/ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu/
[11] https://lore.kernel.org/all/sashiko-outbox-257026@kernel.org/
[12] https://lore.kernel.org/all/27f4072c-cd93-48da-88ba-ebfa3281f8cb@rowland.harvard.edu/
[13] https://lore.kernel.org/all/45962665-37f5-46de-9b45-7344da75962e@rowland.harvard.edu/
[14] https://lore.kernel.org/all/20261214105409.60cc0af2.michal.pecio@gmail.com/
[15] https://lore.kernel.org/all/sashiko-outbox-264017@kernel.org/

Mateusz

Mateusz Sikora (7):
  USB: core: factor out waiting for an urb to become idle
  USB: core: add helpers to kill and poison several urbs at once
  USB: cdc-acm: poison the read urbs together
  USB: serial: kill and poison the read urbs together
  USB: serial: allow drivers to use more read urbs
  USB: serial: ch341: do not log -EPERM on interrupt urb resubmission
  USB: serial: ch341: use more read urbs

 Documentation/driver-api/usb/URB.rst |  13 +++
 drivers/usb/class/cdc-acm.c          |   3 +-
 drivers/usb/core/hcd.c               | 150 +++++++++++++++++++++++++++
 drivers/usb/core/urb.c               |  98 ++++++++++++++++-
 drivers/usb/serial/ch341.c           |   3 +-
 drivers/usb/serial/generic.c         |   9 +-
 drivers/usb/serial/usb-serial.c      |  16 ++-
 include/linux/usb.h                  |   2 +
 include/linux/usb/hcd.h              |   3 +
 include/linux/usb/serial.h           |  11 +-
 10 files changed, 292 insertions(+), 16 deletions(-)


base-commit: f5fd97d3c99ff17af9ab045d5a007fea4e922767
-- 
2.54.0 (Apple Git-157)

