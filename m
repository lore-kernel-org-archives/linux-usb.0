Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224338;
	b=ZcxWZXq3xuDAj8D5LZdo2DoYebrAuPuBS7B628MUg75V5/STwLbWKbGxX6O1LXHoainU
	 FX9TBA/EcjOUgn1uRzcmRbbjYX4ziWH/Biz+Q+PVUsgGo115TA5zNmtNO8n1Gt8DeFJ4w
	 cIuWskrlU2auUvvyFHSNBa2AUTqKQEbZ2ASdtx3A6FMteOoD9YJ5INaFWkXO12ejficsH
	 Q6LF+t7FW3z6OT6bM0eevk/s52XOqgLmGTeAr+kpI+pXoYnc+kw301XHWMcLRS1+rzm4e
	 YbHABM6uDkhu717amYQ3BWbzmCYRNK7mPrTRpk55nhNjdWeDYCuEJHxntyyLiLvoWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
	b=uSwwjlXHYhbFaccB9BJqyT+RHb/wmSNv591vs7hBkKf4esSkX0N2zUyCtL2vOV7mVhF9
	 bHjFYvwU0grcXNrG9fXgcT3528VLGCJR9Upt/tJ8X7CPng8RgYUTB6LK1h63rnqG/D0+z
	 IrEBcQ/Uqcw6mGH+i8T2GcpDR6FBJRCNF1vXFjV0neQoQY3U7Ae6slOritZ7m+G1aaU9F
	 LADkXvgXFYlUriD/b/ojkfQTp1olygrMrcXLUOx9L5poVAMSV4w0krobX0o9fhusnyMpc
	 PZC/gZSrOTfpzK39kK5jHIplboZN0MHcanH8n9OYOJN//AAGJADypzMgInpb2R0/SkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3yqYUCu;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4817E606A31F
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 18:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4817E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e3yqYUCu
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1a3c08d6928so4034560c88.0
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 10:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224337; x=1798829137; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
        b=e3yqYUCuDh7boEBj1zAxW7KYaRR2tK4SbZFawHmY2da0QYq0JpwucGBERplIckHTAQ
         wBhvzHkPKwzA/6vVSSXZrGvKGE/OQDn+Y4Dye4RgxRDW2HqEPDi9AfeGWU8JRLefv11O
         NBD3vFWxt9DgZpohUDRVV60yEFQqy3lhlpWyZvL+6t6mMAZjARSXX/F6C/Gp3uDOL7eK
         Z4fnPWgWHuyZ2gQrWrmNxlgFVPuhGed60ytARnKX95OgwomxonhcbpnQ5tpbVHyGVd6I
         VJZ0JE0dvUAW5hbpz8w6xiqWzP/AxNjtH3huvNr31q858yXTwmBFTqdPSBbHs09ZalW3
         NNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224337; x=1798829137;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+OyUWvD7iNWVBy0vn/TOH1f64lnxivpO9pxuCgpGnY=;
        b=Swe1tQ3cMPbaih+WkB8f0vlylZFNZ+5acFe+KZhKMXbN6+2rOphCRZh7b9L7dt7PXI
         fwckBlXcDYOyM6IPhPk3TLbSpCVPDbQMX3Q+1VUya1RCZW7ciKNa01rxKAu+hJljiOep
         /XcbKQpPrmrN/mwws6GqOXjTHdszStVpSsC2aklfw+VDTKyv6m2ogNQpMB5g2H4VBGLr
         fEAxo03VeR4QDaJOtfzh04oqDnBA+GUZfIaZMEW5HDDHkZZyiUP8cXr4ejpZvf17seqP
         t0lAFQ90z/xOqpRTI0FogecLabMcWqrEj1m6Fkc0ipDlUwAtrGONyFq0zLOXrWY+SG1M
         vW7Q==
X-Gm-Message-State: AB4q+uEeVcqX27bQm2EhC28uT7UfKZ5C7DJJm+GI1/3uG7xCMTvezz0r
	VUuB2FiAlvzPAmKmOvfWi+ie7JJnT928thcz2Un7I3Fr+DvGAOKii3U=
X-Gm-Gg: AZFdTZfcoN7F5fP/MmBUn7uODp+qe9eXqJKwJMCbTdkn8RecjUdfwTJaGS8SxAg8e2M
	B69rWDmW+Lu0KSl2ziyVxS79KgVHsBAPNS/qcW1QzSpwBk7iwfHsB0iURZ+55d7oxZc869gi33g
	sUU5Nzq0/GjDr3Cko179MzMPjPo83D84Cu1YdKnkG2+85g8+fnqbOCZxR5BDOyVBrqklSUQqhjm
	1PYghLZd5JkR/gZZDKYnBddQUuPx5ipRNga4aLGQxxL8EPSOMDID3srnrNV5//oulvQj58yKIN7
	vAzolu2ou5VljOVTnXqRX31T5Wcn3Pbb+Hd87P3RWmLg+3MS2vkTt5zfmYHYDZ1KoJ/M5NrMfmL
	PB3X8nWYN2N20XP9F3Ob4NXE9pv+4LckphOZRPY6sJo3NAujWDllEveGYCbZmpjsI0GFySL4cdk
	74aOov3aJpCuAkcba2X2OrggddOr2OvpovsMJ6XQMDCOlHIvXnbjI3xY0+j1ZLvkrz7YIjSupvr
	jMo/yLEeDi1iQ8m8NA6nDsAc+UFfisOJ6mV+lon46gKH/kItUu3seRiI+FVJLIMhWd+yCLpeIrY
	6TjElYiIcUq7Q9N4snepXJpPsgeH32tvpi94/RyaavkwQ2c=
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr10323450c88.1.1798224337198;
        Fri, 25 Dec 2026 10:45:37 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.123])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm58643374c88.12.2026.12.25.10.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:45:36 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v3 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 20:45:36 +0200
Message-ID: <1798224336.9820-1-zeroxjacks@gmail.com>
In-Reply-To: <20261225170335.1019-1-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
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

This replaces v2.  The two fixes keep their shape: the transmit request
still goes back on tx_reqs and the receive request still goes back on
rx_reqs.  What changed is what serialises teardown against the file
operations, because the review of v2 was right about that.

The review of 1/2 said the new lock in printer_func_unbind() does not
serialise against printer_poll(), which drops lock_printer_io before
poll_wait() and then reads the lists under dev->lock only.  That is
correct, and the commit message of v2 1/2 was wrong to say otherwise.
Unbind now moves the lists out under dev->lock before it frees them, so a
poller cannot see a list that is being drained entry by entry, and
printer_poll() tests dev->interface after the wait, so that a poller woken
by the disconnect reports it instead of the readiness of a device that is
gone.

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


Ibrahim Zain (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 142 ++++++++++++++++++------
 1 file changed, 110 insertions(+), 32 deletions(-)

-- 
2.34.1


