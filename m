Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074474;
	b=yenzQXhQyS0bLuCg8nvlvtg3SIlNF4aT8otfv9BRK8uvTLwdt7UOM47o5YN9VyQvaPuw
	 6hcLwGzpXWbJ/QF3B7Alj2li++HKbDAjqyKK23IFwiV1A82VVdiWI6ASpmqzPAvltsaHm
	 xG22ET//oWHJ+h6pui8N82jEgn6bbR7h5Icbt2SxTDcHf4Gn/GHIRTGkTdpWCRi6cA4O5
	 ky/pv/EkUwRuYFWPL5pFG2bTRLZQJ/cVMa4NrwO8wDxsk/aMO6vnnDm3JMRaNf45XeD7J
	 sccm1ahcRIibN1R/OpYwi/tPTzTV+nZ5UnxNFDVxPI4m4VGnA8OlKfNQMvSR2TG2qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
	b=su6S2PLKUsPAmnBk6bSl5elMko4x5a2H68OKWKz0jA7tGYslPqkyoBmQo8AVlVb1wPvh
	 vJoqpDxseRtM4zCkyUBXu0UGhursLQhXkhQEKvnj7tupy2rZmut7HSUinB+GtIAL69cst
	 yhNe8xSPeBt6EOSWWDADwWR/tDuHYNp97MAUGH8+qU+GGlpsx4+I00EEF7MtYN+AIO++k
	 RtWSWPuxQ+lrrHSoeBanx/ksFO+DZI/rliUnq0A96NVh0hGaM/Qh/YxBxwQeeiMynrtmR
	 M/KdFwm8t/sF9zO8zoZwxbmSpxRK7kCDAPDCbfpl9URxd65ONB20ny0aZQBnYPsKUiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDHuN6O3;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101A0606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 11:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDHuN6O3
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so2707092eec.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 03:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074473; x=1797679273; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
        b=hDHuN6O33eZWnRHBdsfzihwNwJAma2Ye8aowAM+rpre9TghGKmR6MT1eGUE7JFcJBW
         uTXioCKFezlwXXzsuTs8bcCXFNe6VG9T6jmGj6wWztHeDA32KQexEbXyGZfB+RtpC/NS
         im3rQvtRXL6RDHXrsaFsOtndX6N9Hbi8K6EQ+0BvUloNJeGvddjNzR2d0xF9qROzV7fA
         X64G3DohKeIQ04VnirWVUfztvbYCfuBSC0cgNlIZZI40kLkDrGy0kxYJkyqZsFP8NiK9
         FIwi5VDPiNclpuVLzKldIJjtAPfKNr7ZwhJ4r3c9TC18w50NF0YYWDYmPMEFC3kkWkj+
         1OJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074473; x=1797679273;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28nYJitVv3Rq7so2pll4Yq/UXML5OBZW1lYAar5ywGw=;
        b=LuG/6G4NbF6M55KCOosddCif6oYfiBN75QfF+YtjbI/+XKNpPT86WHDHCA2SmH6o1J
         GH4o/8+WSim9yxig7vA3SXJ0AC/Yie9xxFocY6u1RbfKibKLAIguX8yaKk8kz6XDviHy
         5zT5osgf+N9x8bLDDMhT4ybFgLsWSG0h8NEL5hmlzMAJLXQP7vYhS1lq8n2vYztNc65J
         W9X2pMqNZdx7DJq30r0TT45aEvGV/Qr1yYL1VvV6Ehtlr7H2K8xIc0EX/yNYK0la+ii9
         gFU+sGlK53Ji0LYQdBDgopPFEGpQRVgj7qqoY93SzqRjl6lrMJtV03GL5Gz7tm/pr4M0
         NcBg==
X-Forwarded-Encrypted: i=1; AL+hErGIfXfHelV8X97F1jQPKWGkBC+rtM5qFUTIne0FFHbVk/qVOxRR47TKAP7QVKDtsrQ5+4qyeguPerQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmBpi8sFT5u7udxmTXQ7LURHZB3DVEBrFnF9FWvEcPKt9PQGGS
	0hepV/4DKuYLAuYLPNfzfowPd/Lo6p+S/N8RGP1nzb2unxMnKavyazyS
X-Gm-Gg: AZFdTZdcMfAaQaW4jo+0H1XZoTSraRfaWdmeNNUSxMN97A2P7yx9lu3Y5sgzzV9iRc/
	qB0CA5Ld6aHHvA35u7UttS8EJCXnlrBhjDTeRwmJTR5xQAPmiLSXqbBjGxkXCUlThncwYcd1uqo
	pU7Q6qXtkoX83s5eC6pnbtlXJDnRHqN/NH17jaa5ZN2uGLDR3W4QaUjE4QZYCzU+V/ds/jvuEc+
	0av65D8ocYynqhCDXmiygYFOibVDFFDCKgr100ZM9nW6wbTqDZ3JFyTdP7G8xLcaMPWj8ra2kX4
	ynjEg0enE2afGvqjvYBnVpKik3odaPaNN1WKI+RnhkhzW791uaBS3mIQq1kDukQQCTxFXf2ZELp
	xIBrOxEMtnM6cHtL/vnSdA7yIU0FvhfBog7JGzGH7WbQhIS3LS5QY0ghDM+bKCYgzC/nG0Brver
	JjVPXxXSEZVGtiFMeSGwwrhZdwggLR0q5AaVnuX22O7GP13N1Zh6KomiAHdGs4QlEqqxzISSF6N
	N6eGXm0dmhtdx8mEgyNGCGom2HDhyqnBLKXc92Pa8EMksL5vU59Bv3G8xNqzmePY34kwVimYfhz
	vexgaWcIMjx4ES2fAjpQDESePg+Lhh4Z8HAkUqCEUmiXod4iuwvPkl6SRId9x7IlVM6Gp0H6Wz3
	wDzMw5Q==
X-Received: by 2002:a05:7300:b599:b0:387:52b8:e54f with SMTP id 5a478bee46e88-389fc92dd87mr625217eec.10.1797074473027;
        Sat, 12 Dec 2026 03:21:13 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm6098077eec.9.2026.12.12.03.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:12 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Subject: [PATCH v4 0/2] usb: gadget: u_serial: Fix the console request's
 lifetime
Date: Sat, 12 Dec 2026 08:21:04 -0300
Message-Id: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43NQQ6CMBQE0KuYrv2m/bSluPIexgWUj9YgVQpEQ
 7i7FBNjXBiXk8y8GVmg1lFg29XIWhpccL6Zg1yvmD3lzZHAlXNmyFHzDA30EBd5DdY3wdcEJd1
 66gmqLM14bsikVrN5fm2pcveF3h9eOfTFmWwXvdg4udD59rF8DyL2/rgZBAgopCy1UUbpBHfHS
 +7qjfUXFm8GfENCIP6AEDgY5FWilMGU9DeUfELqB5TMUCHTSpPkorTiE5qm6QmiBWJTZAEAAA=
 =
X-Change-ID: 20260928-u-serial-console-dequeue-f9790a8e87c6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
 Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797074469; l=4432;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=8t4mEoJFSgWuQlHas2EEEggPxAdNbR9yoSZe1uEdxqo=;
 b=hzrPiPjYM3wftdxPpPkJqsYnXC5YESKbvBiyx9tmPCeXrmeY5W7rjKJ18dBfyWSGnnXYSL9zo
 EWtIk4CP86yA2bBk5PRtooyQEMkNJOnyaZ2P29NsJ4kgxrd5cn7FX/o
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The console does not follow the gadget API's rule that a queued
request belongs to the controller until its completion runs: it reads
req->length while the request is queued, frees the request right after
an asynchronous usb_ep_dequeue(), and can free it while
__gs_console_push() is still queueing it. Patch 2 frees the request
only once it is back. This also removes the idle dequeue from
gserial_disconnect() that produced "request ... was not queued" at each
suspend, which v1 was about. Patch 2 relies on patch 1: the configfs
console attribute sets and clears port->console outside port_lock,
which connect and disconnect use to find the console.

---
Changes in v4:
- Patch 2, per Greg Kroah-Hartman's review: document struct gs_console
  in kernel-doc, with what each lock protects; move busy to the end of
  the structure, where it leaves no hole; take every lock of the console
  code with guard() or scoped_guard().
- Patch 1: unchanged.
- Link to v3: https://patch.msgid.link/20261125-u-serial-console-dequeue-v3-0-b47f6e401dc1@gmail.com

Changes in v3:
- Patch 2: queue the request under a new lock, cons->tx_lock, which the
  disconnect also takes, so that a disconnect waits for a queue in
  progress. In v2, a set_alt could disable and re-enable the endpoint
  while gs_console_work() was queueing, and the orphaned request was
  then queued on the new connection, out of reach of gs_console_exit(),
  as Sashiko found [2]. A failed queue no longer finds the request
  orphaned, so only the completion frees an orphaned request.
  gserial_disconnect() disconnects the console after dropping
  port_lock, since the controller may complete a tty write from inside
  usb_ep_queue(), and gs_write_complete() takes port_lock.
- Patch 1: unchanged.
- Link to v2: https://patch.msgid.link/20261122-u-serial-console-dequeue-v2-0-820f355827e6@gmail.com

Changes in v2:
- Rework, per Sashiko's review of v1 [1]: instead of skipping the
  dequeue of an idle request, free the request only once it is back.
  v1 kept the use-after-free, and could still dequeue a request after a
  failed queue.
- New patch 1, for a race the rework depends on.
- Link to v1: https://patch.msgid.link/20260928-u-serial-console-dequeue-v1-1-b44d68585632@gmail.com

Tested on a Motorola Moto X4 (XT1900-6, SDM630, dwc3) with linux-next's
u_serial.c plus this series, built in the sdm660-mainline 7.3.6 tree;
linux-next itself was only build-tested. With KASAN and the console on
ttyGS0, the control being the same file without the series:
- A host bus reset during console output: a slab-use-after-free in
  dwc3_gadget_giveback() at each of 3 resets without the series, none
  in 20 with it.
- The console turned off through configfs with its request queued and
  the host not reading: the request is cancelled and freed by its
  completion, with no KASAN report, over 5 rounds. Without the series,
  KASAN caught dwc3 giving it back after it was freed, in each round.
- The configfs write racing a host reset, with a delay added inside
  gs_console_init() and gs_console_exit(): one connect per console,
  and no request left on a released console. Without patch 1, a second
  connect or a request on the released console in 10 of 10 rounds.
- A host reset while gs_console_work() is queueing, with a delay
  added before usb_ep_queue(): with v2, the orphaned request was queued
  on the new connection in 5 of 5 rounds. With this series, in the 9
  rounds of 10 where the reset landed in the delay, the disconnect
  waited, the queue failed and the disconnect freed the idle request.
Without KASAN, with console=null so that ttyGS0 is not a console: no
"was not queued" over three suspends.

[1] https://sashiko.dev/#/patchset/20260928-u-serial-console-dequeue-v1-1-b44d68585632@gmail.com
[2] https://sashiko.dev/#/patchset/20261122-u-serial-console-dequeue-v2-0-820f355827e6@gmail.com

---
Fabricio Akio (2):
      usb: gadget: u_serial: Publish the console only under port_lock
      usb: gadget: u_serial: Free the console request only once it is back

 drivers/usb/gadget/function/u_serial.c | 261 +++++++++++++++++++++++----------
 1 file changed, 185 insertions(+), 76 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20260928-u-serial-console-dequeue-f9790a8e87c6

Best regards,
--  
Fabricio Akio <fabricioakio@gmail.com>

