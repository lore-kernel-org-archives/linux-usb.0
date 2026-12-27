Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412199;
	b=n5hTclKAB3GeS7C52hWCzN3CEJOmiDFj903C3vXj4QO1Z1YWFRnwcPLIecrNfoV6fHpq
	 I9CIDaDmZ7A3ucj6qgef4vIEf22PbMeO6QRuzx8REB/JskuOCWkVUl6jT1jQmueAi7bgn
	 bhKUx2s49EqQ6SdGiXn5hPzHi/kDgTtXayTXviYCJDu9sG7lBoRmSJQVeU7xr5WEy6KEZ
	 24zI6gOYwS/gJMTw3datAdXvTv0XnbBhwguHag85NiapNwgqBGxajU+y07JgedsSNwUAC
	 fAVgzkd57CtUZQqxDbhHAr3kDNpHSJw2Ry5vQj8XhNKmqHyLM8sQPF/VmspxrVRdRCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
	b=s83vpaUMuXwQCVqPwEVIKluTsxEXpGlaOy+qjXHxPFdzaFrFaRfTSMhJYK6peHjG5MGA
	 h6WWxsfTTio5gg8NZYF4Axf8e9QOa8Vvh+V7CEWGMjfKSlI7EzQeQH3p5DDQxFOsPa6HD
	 Junpk+Tc1OoQVcBK0o/p6yPfzt3r27s6V4PRvC6CkZM0Jf6DCttxYh2t3zc4reNPeRxug
	 1iN4hz8bEgRuPScJgRuZPHxR4vYISMwppdIOGRFqaui2386a9rHAUK51cas5Yc/MzCOOo
	 p+PQ1IYYgQdwpbnvzDZLsVmtAZ0xApqKndChDxl2FmlB2POekUicE6d1fWJG5JfGgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wshd7sYN;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89070606A32A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89070606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wshd7sYN
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f723cd65f8so20548755ad.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 14:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798412199; x=1799016999; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
        b=wshd7sYNwqXVm8Zh7z55gg/WtJ4LjkkqK67XUnZozCWlKXNQKMl/vmJ5BWYFpf111X
         4o9nmsSo7elJvGVjlZOWw8LH4oX0zAjKOxXCGXpv6n9s1wMB+eV1aXSimFjt4+SuJxi2
         tmrdYuzCS18Pt37xBV2N+ziHwOgf1M9A3rXyoSWCS0ktpKS5uJSQguPvuYWd7MxLLKVM
         KF9OBFUkv/y7bUqJoIIk22MjFLQsv4Sy65kxN/HF+v81yTbrjx9M8NnXE9pFYdf9X+hG
         slMtbd1THyJm/kRymMo6uZWD/wDxL5knb8XLrVoQri1s6EV7SQfJPN8UY9OfNiSlo7Ry
         ck7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798412199; x=1799016999;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WQ92nBxLUTgS2qKsJPlQVIRtrgteVssihDcJo3KsOfE=;
        b=cZavQ3rw27E/WzvevwjhUG4kj+W9/1+Ss9D6+d+sp+gHdO30Dx6e8aK828BHvV/gC0
         gnjztxOAWT9KwxUwvojrFeP4RWBQghKVrxUaZ0/EHAU29KFTt+BEQlGzghvtLLa1SjY/
         E/ZIrV1JWM9g7Rk3zJjhgBuaohts/UnP3foVbE2i4z2T50ZfCIoRuLZsguqmGddf4QAI
         GB+BP4Osn2Vl+lVD5M5IVkrD/H47UDjAh80emabgrClL6JvazOeJGi3wtv/7Koh2FU31
         da1SmA2LYBfhcXk4ClplYzn/GcbRRhltZ/2O6E/7FzAPzYpBxMyEsYVqAXG7nq7nvy03
         iWVA==
X-Gm-Message-State: AB4q+uHZxHg6wHEUSCZsH+en7BqYQm8jcU7p/1x7kRgQ4UGTN7NDh1Of
	Tawh1m+LDoqbnzuzQnefexBNJS+VNgr4IQtAMvNet8SNcOkr873vdlq3vwuWnvDOAjQU
X-Gm-Gg: AZFdTZdV9Wog1Zs5yF6p+Y5aIvoVU3diyWJuzCBbE2sfBC+MXyICp2bPkxYim244pCt
	w6Qin5QCIwI31HEPU2CjH7TXHK+IKUWFNHruHJRpU03ZrnjxxWxFKqGH+UCZ47X6cOrW5z0uBx6
	v68Uuu0/yy3QI18fCOgHEmM6XCa83971Y2hClF6Ej8RvXUbPmnHyqBjHdIkvvZvsj8o8dPFrcN2
	DvnAH3yH1loF30onJJvF4IFIAiD6FhtXK04JjNIUlp7sY4EmBXbIGRxHDmbZ2MR9hP0wh1njaCh
	NvnGul9MqtHhaiYdvomzxbXdACvV3S0BcMEcDeIfE8Yxw5S31uqN/DPhZhtgmDsZjFeW1vmXeDw
	kHz77vE5KRlE1Pr9+B4mZ1R8oWY+6qOprnHZHBOfV1EqFjQoeLmrgGn332Qrt+7UpCLYGWz+NCT
	B2aFgyaehwfLf0i+uMdDa1cY1P0Z5NMTMxvX5OPRF941G3CplM5ze/y+zmKIT5mN1UkeZimwLxI
	rHi57p+iGKA3LRDeruKgkmRdNnBnchC0bGfvDHW/rRu272AmQfwhryow+ipUGEMO2PRvksjh2Ui
	yInam8L2XfbsNvs51+D0OE7hR48TH+0uSw3bDp4dUzZQi6E=
X-Received: by 2002:a17:902:ec81:b0:2f7:5b57:b34e with SMTP id d9443c01a7336-2f77225aca7mr105438155ad.33.1798412198893;
        Sun, 27 Dec 2026 14:56:38 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f793fa385esm90614785ad.71.2026.12.27.14.56.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:56:38 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: gregkh@linuxfoundation.org, stable@vger.kernel.org
Subject: [PATCH v10 0/4] usb: gadget: f_printer: fix the requests lost when
 the interface goes away
Date: Mon, 28 Dec 2026 00:56:38 +0200
Message-ID: <179841219812.1023.10450969136779101254@gmail.com>
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This series fixes the requests that are lost when the printer function's
interface goes away, and the hangs that follow from them.

1/4 keeps the io requests reachable across a disable: it puts a transmit
request back on the free list before leaving, serialises
printer_func_unbind() with the file operations, takes the interface down
before that serialisation, and ends the waits in read() and write() when
the interface goes down.
2/4 hands the receive request that the copy loop holds back to the free
list.
3/4 clears the receive request that unbind frees, so the next bind does
not read from it.
4/4 reports the disconnect to pollers.

Changes in v10, in the order the review of v9 raised them:

- printer_reset_interface() no longer lets a second caller leave while the
  first caller's disables are still running.  It is serialised by a new
  dev->lock_reset mutex, and set_interface() and printer_soft_reset() hold
  that mutex across their whole sequence and not only the reset, so a
  second caller waits for the endpoint disables the first one issued
  instead of returning at the dev->interface test.  An unbind can no
  longer free the requests, the descriptors or dev itself under a running
  disable, and a reconfiguration can no longer enable an endpoint after a
  teardown has taken the interface down.

- The copy to and from the caller's buffer no longer happens with
  lock_printer_io held.  The copy faults, and a page that never faults in
  kept printer_func_unbind() out of the driver for as long as the caller
  kept it missing, underneath the locks that a UDC detach and configfs
  already hold.  Both file operations now stage the bytes in a kernel
  buffer: printer_write() reads the caller's data before it takes a
  request, and printer_read() takes the bytes out of the request under
  dev->lock, leaves the request on a new dev->rx_copy list, and copies
  them out with no lock held.  printer_func_unbind() splices dev->rx_copy
  together with the other lists, so a request that a reader is in the
  middle of a copy with is freed by the teardown.

- printer_func_unbind() sets dev->unbinding before it takes the interface
  down.  printer_func_set_alt(), printer_soft_reset(), printer_read() and
  printer_write() check it and refuse to go on, so a SET_INTERFACE or a
  SOFT_RESET that arrives during the teardown can no longer re-enable the
  endpoints, and a waiter that the reset woke can no longer find the
  interface back up and go back to sleep on a queue the teardown is
  waiting to drain.

- dev->interface_gen is stored with WRITE_ONCE().  The two wait conditions
  read it with READ_ONCE() and nothing serialises them, so the plain
  increment was a data race that KCSAN reports.

Base: the series is cut against v7.4 (87b69755cfd3), because that is the
tree the v9 text applies to cleanly and the patches here are generated
against it.  The runtime notes carried in the v9 patches name usb-next
190437dbf86e as the tree those runs were made on.  That commit is not in
mainline, and I did not rebase onto it: a tree at 190437dbf86e may need a
conflict check, and I would rather be told about one than guess at it.

Testing: the v10 text has not been built and has not been run.  The runs
quoted in the individual patches were made on the v7 text, and some were
repeated on the v9 text; the paths they exercise are the ones that changed
here, so they do not carry over to this series.  What has been checked is
that the four patches apply to v7.4 in order without fuzz.  A build and a
run on this text are what I owe the list next.

---
Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

319	66	drivers/usb/gadget/function/f_printer.c
12	2	drivers/usb/gadget/function/f_printer.c
7	3	drivers/usb/gadget/function/f_printer.c
29	10	drivers/usb/gadget/function/f_printer.c
-- 
2.43.0
