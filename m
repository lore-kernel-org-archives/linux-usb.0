Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228701;
	b=YOiRXVQv6R73ngHKC0ozg26YyL5WKZ8AJuCRtUMqRYfgCGmbvZnLoGLagD+c4I4VT1Yq
	 C/bxbWuDQTHA/f+UTQi+d9KKr/gB6YKhEBZVab9r0iBoSM1qTSrakzqm+pGG6jmFgRefz
	 NRQE0CbZTWqLxme9YtLPWBypZR3+1v+QYPgYfGUGO6XRv/M+Vrg5+gWntKgf3SW+lkDwm
	 q9M+yupe4d/krlLSSNBsvKzMCDcNXo9J3s0PQB14LhNHD0wOxy6SlJFrNG9ACLFsBh55a
	 BM18Vj+kBYwAiiFPyU/4KAjlg4SUjBCxx++lA0zJpNfl/t2EIcG5a453nRbLE//76Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Vnzuouv66yoqCJPxTbYhOAyNGJ42pMfIJTTYPpT0LY=;
	b=L8tC/OJGH/+zZrLa/n+bPva2F0mSGbRSVNXIhdzV20Vkzi3R9cgjzNitdW05Qc0Gn3Ha
	 x9zQcSYGWdNP9wZfYkvAx5Gyb5j/xCb2VQerNGlgITrtMVrj52kTWmf+XDUMAznO/47DY
	 pl39csSSHcZGlE7eZKKvg8tCQThQ51+Q7soupVVDvaJuRtXtknfQV/3EeddYBtDPU5hOP
	 6Tz4/wqh0vrsUS24pWuuo0edwJ7zTunEUCx9dAbC2BimTj/jLSuwosOOITorXBNTAvKh+
	 2QWpylcQgbWMgc5ZPAWPDh7Ryl67ANfQqFwyO0LE1a6nDBuZ2ESY/3QFJWQMUrfU4jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXnxgGV7;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFE4606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 19:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXnxgGV7
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1897685b3a.3
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 11:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228700; x=1798833500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Vnzuouv66yoqCJPxTbYhOAyNGJ42pMfIJTTYPpT0LY=;
        b=fXnxgGV7MHSqSfuX9XaPXzqBOpW+aT/ovOukmkH55ccYm8bbzjUXqXtbbGmZilLLKS
         seL5Aq8RIMrlBI/IwF6EXbfzjEYie4M7Y0KnPzybrw4viiTMY7D6hx8kdyjur+vqePK3
         FjJmpFgW04tcnWukXKktD6vV7txSP3fEOMQHJ42dhge2tfvf1x64QCbQyjD0rr/JfrH4
         N1g8Q/I9C2GHqLSAhDFF7/f2wO/+H9xAmOmdyXZdzNw6RjBMdg3Ig9rGkm9yfN3/og7G
         EV6872pyHHsC423j6WTrrbK31Ce+cJ7KigxDEzc4RBWTL+FwPoAevg6PS9bQhsZsVLJA
         GcNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228700; x=1798833500;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Vnzuouv66yoqCJPxTbYhOAyNGJ42pMfIJTTYPpT0LY=;
        b=MyFJXC0SZGFG8T9CDS6kjrKpVG9bPY0xuAYgVqnoQ4YRp3Xk1XlNPGiKPAjFZo9WRO
         A1opNkov5vTwYsr55qLNzMTyC4cgcRyjjF0Iv7OcycehpzaTPMpREpH3DfqwJjuq+yIC
         4z1ZrUALcTvA6P4TdjvsPLUTNgRopi2OFN7p6CcuE1ayZTZDNzirjS/m1MWeR1FrDGsT
         efYiSQiuSpIWireUEczWlGOiwCV2J0VCgPz3WiUtSQEXftEJtr5tBAPWBcx+Aczl9qNd
         Wh3Cx2uHc3ju9W6J/QOwtRU5tG7x2/lBdly2/Y4ScwPHH97O04YkHiXpHtCcwYlvxhLN
         9z3w==
X-Gm-Message-State: AB4q+uER77COGyQHovkjMEW7eZm7VSukr/InS8Seqb5UPTfDWpDeyfkh
	X+I50WcJiMZbJUsuEhR90AJf3MDT+gGHdZjwsPhXRw/coeWZBZQ5a98=
X-Gm-Gg: AZFdTZf1FGfaabGGZcUBsHZkdxuDDnAGHZANnV4IYZLLLeGhyGOxTPy3dvTLbYlCBms
	L41YANsKqNwMcW7KzahM2mYw+oVTBoUX9TwKu4Z4LGL2OXSbWPPVbJQiqMwt+TYOfa58qicUKxX
	4Vq49lCw6SXKZTolN1+IGgtb/6eAQamXNn54DrX8n3TkEfJ1sOxk0WNPFxyqL13TzPTJfasIJ4y
	1qfdeWnsIbbJZptRJwdOZderMo68H9ren0f99UTdU5Soipdtq9LbQmDkMQzUe5Bb+Fx/GgSu0iy
	mNgDD+4M7s6ZRay4indY+tO2VAW0XPE/QTafASyT2AX5sTaJSaf2XI/dWWo6jK0O/lGPBxqYdKS
	KMT9zvpw+PcRv7wLCRrt99NI7a9SsDr9p2HKf+6fXTY4lgnDAeElwyO7ORdW9pSDkf2C1orYqrJ
	nXwuE/KhL1rN5gb441DgNqV1kFBJk+Ft/c8FGpXwpuxcIEMta+dABpbLCVEOFNgHPXUzg4uQtDO
	STwMZQXucst1H1qAnJ/ucR4CO+/VZfBIlL41u6JpcmlgEkFGB2INGo/zCH29a+6/fO9Txu8rdOM
	Cxa4oGTw104oU35011OYpQQQhtHEIINuqfln1didmniIcd63yy1Zj/E2C1g7Uo4Rggqd1KW8fmn
	ry4n9BUme+cEIK2917JiaTQrAHKFf5etLqdgnVCPf9ZsQLe02P/ebnQ==
X-Received: by 2002:a17:90b:4c8a:b0:3bb:c362:fad0 with SMTP id 98e67ed59e1d1-3bbc362fd08mr9382163a91.10.1798228699765;
        Fri, 25 Dec 2026 11:58:19 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm35049063a91.4.2026.12.25.11.58.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:19 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.3530-1-zeroxjacks@gmail.com>
In-Reply-To: <1798224336.9820-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com>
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

This replaces v3.  The two fixes keep their shape: the transmit request
still goes back on tx_reqs and the receive request still goes back on
rx_reqs.  What changed is what serialises teardown against the file
operations, because the review of v2 was right about that.

Changes in v4:
- 2/4: the comment in printer_read() names printer_write() instead of
  pointing at a function that is defined below it;
- 3/4: a Fixes tag for the commit the dangling receive request came
  from, 25a010c8c1a5 ("USB: add Printer Gadget Driver"), and a body
  sentence that says so;
- 4/4: the Fixes tag in v3 named e587a7633dfe, which does not touch
  printer_poll().  The early test of dev->interface in printer_poll()
  and the status path that does not repeat it came from
  7f2ca14d2f9b, so the tag names that commit now.  The commit message
  and the comment also no longer say that poll_wait() sleeps: it
  registers the queue and returns, and the test after it is what
  catches the interface going away inside the same call.

The review of 1/2 said the new lock in printer_func_unbind() does not
serialise against printer_poll(), which drops lock_printer_io before
poll_wait() and then reads the lists under dev->lock only.  That is
correct, and the commit message of v2 1/2 was wrong to say otherwise.
Unbind now moves the lists out under dev->lock before it frees them, so a
poller cannot see a list that is being drained entry by entry, and
printer_poll() tests dev->interface after it registers with poll_wait(),
so that a caller woken from poll(2) reports the disconnect instead of the
readiness of a device that is gone.

The review also said the new wakes should be wake_up_interruptible_all():
with a duplicated fd in more than one epoll instance registered
EPOLLEXCLUSIVE, wake_up_interruptible() stops after the first exclusive
waiter.  Correct, and fixed.

The review said dev->interface is read in the new wait conditions without
READ_ONCE() and written by set_interface() without WRITE_ONCE().  Correct,
and fixed.  I used WRITE_ONCE() rather than taking dev->lock in
set_interface(): the store only publishes the number, and a file operation
that races with it either reads -1 and gets -ENODEV or reads the number.
Every other access is made with dev->lock held.

The review of 2/2 said the requeue after the wait on rx_wait is dead code.
Correct: that wait is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not, so there is
never a request in the local at that point.  It is gone.  The commit
message also no longer claims that unbind misses dev->current_rx_req,
which it does free.

The one point I have not fixed is the Medium.  The wait is real:
printer_write() and printer_read() hold lock_printer_io across
copy_from_user() and copy_to_user(), and teardown cannot free a request
that a copy is still writing to, so either the teardown waits for the copy
or the copy stops touching the request.  The second one means copying
through a bounce buffer, which changes the data path of the driver and the
size of a single write, and I do not think that belongs in a fix that is
marked for stable; I would rather send it as its own series if you want
it.  What bounds the wait is that the faulting page belongs to the process
that holds the fd, and the same page already stalls every other operation
on the device, because they all take that mutex.  That is written into the
comment above the lock now instead of being left implicit.

While doing the receive side I found a defect the review does not mention
and that is older than this series: printer_func_unbind() frees
dev->current_rx_req but leaves the pointer and dev->current_rx_bytes in
the printer_dev, which configfs keeps for the next bind, so the first read
after a rebind copies from and requeues a freed request.  It is the third
patch.

Rohith Kollalsi's Tested-by was given for v1 and he has since narrowed it
to the test he describes; his follow-up names the unbind race, which is
what the first patch is about.  I have not carried the tag forward.

This is against usb-next 190437dbf86e.  It is built against Linux 7.4
with gcc 11.4 on x86_64, in an allmod-style configuration with
USB_CONFIGFS_F_PRINTER=y: 0 warnings and 0 errors at the default flags,
and 0 warnings at W=1.  It has also been run on dummy_hcd with KASAN; the
sequence and the result are below the diffstat of the third patch.  I do
not have printer hardware.


Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 143 ++++++++++++++++++------
 1 file changed, 111 insertions(+), 32 deletions(-)

-- 
2.34.1


