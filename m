Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230764;
	b=FVRUJWdvy9nKNoqK0O/Mq0PcAp0e9QmmatMAIb9oju+9zRA9lY3NreGNIcNmQSseWgtg
	 qyWDY9YGRh9ArZRuwS5Nz2i9+3mLJ4vkf1IynFzxWA+N2QAzoiDjhhJUKf8z56lhDeYIw
	 +cym5RagwncwV/iRBFIhtE9vnaMOU7cIFJT9pMqr+vOdPoElZlCVFLUpUD0kN4glXksQ3
	 0gBKfW7PL+j2TJeKr63k2TD2NoRZLNYcp5sPlUCi10G2ZA5DxvTz2MxTgFz/RnwCH287e
	 vhu77JOTm8be0h5f0uaGK+64ZDd+TNklw2vGMwxIAHzImoJZO/gnVzj7Gsa+gHkUlwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
	b=0klRnQog4i5scczXmi29WsvI1aIX8qo9d6R0C2WYbAjEJst73tlV5LwjvwQw0kCvd2h3
	 bZvK0QszDu1kn+Q5aH3cobgRJqyk8Pp12Sm8qFw9iCPerX8z7hnNEsFQxo3bx96VpvN1c
	 Nanbt80ttAhc3KCctUQS24o1z/nqC0TYK9u6Z2AQJ8JO9p+Au5LGC/fNEmUbVe8gwfCTe
	 AjTYwBgeCLd+FfUh5w/KJYupAuymvnIpYf+eRrh2tbhFZhuDpFo2AXkxeZnjcEwjMz86x
	 gpyaLE2h56MKrwh4IK/A62UGQlsMIc+fIigeNrmo/ydczoskoaVhPoNKlk+vjX9u7fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgaZoxzL;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 325D5606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 20:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 325D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgaZoxzL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f776e574d7so31941275ad.2
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230762; x=1798835562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
        b=rgaZoxzLWSGUOWnh8BBeVe41lxw7hGxyr5HBjKASOPugPK9tWbCL0mLcn0jF2BwUul
         NgD+eKKwsgFdFpKmgIU+xpoe51JmbGNdLCAo0alAOJFyzsawefHusWTKvtAia13USR48
         nsrYNZHKNjgSWyrG2OE0U1RiQdLrCHXZJbvokR95XwgADvy2l7SnvODDpsxCtphHa0Pk
         FX5sRTalFJYRBU5uu2qC8sP6+v7RNkHiKf8UkAdZWewkBlSHkWqI4++VyCiBvwc530aP
         mBd9g+hk4yi51gaBZZOTZrXGts8fPuu2nZ/uCreP+4HjXSZVZqenSinbyjx2n36NQynz
         NunA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230762; x=1798835562;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+aQ+9YJbcYq68vqmWcdqwAVOGMkhibeqwAmd31iiDnM=;
        b=aPW1tjT+uH+AZrrqzSAYT6Q5QfNTHmVSDAMeXZ7ECBrvjADVoYP8jvJQyrqRh1TXuj
         C7W/u86PgtKIGlGHbZxI3IhZsLgVNb3vR5UgnaSdxXQjY2UmKTHvqNXiuCi1gZw3/uKB
         yu5j5jvZj7Fxm8MaX3+8c0glagPcv30htu4KFu9si0TIODhgRvysTPLxy6XzBFu9uwsz
         l7xp+s6gUnig3KtmvMtA/5mjPBksN5Bn3JVcpi3U3WFq8znx4LUOkmbf03vEcamoUiIn
         TZ7+73a7KZBQHzJ0A3kUNj4CiQmt0cIdh2WraC7hhZKlyYZFhEdN7LBpUa2Npd3neqAH
         Guew==
X-Gm-Message-State: AB4q+uFk5eKS4NktAdWlO5Tsb6ZqeWSxWKPHL0Nep8v5VRPN+9/Yjptu
	euwFmxis5ppBt0L2+UvcXDTBfMAKF6undoD5ApCxJfcKl/27tg+YlnE=
X-Gm-Gg: AZFdTZeUQNEcJmEHoyJd+/XQSJ2LTwnBlpOUTIq1vwZuQtE2LWx2Sc9jhFV0KTnPROe
	BYHry5c/M5KCBNq+sEk8V9N/8wJ1WNPL5kHPxr0ZylpCUrVT33CbxeNw73Dd6UbIpPfEeRLKPph
	pB2voESzu9YLWSYAGS93NlapmyzXyL/YQ/agfTqBZvoonaAGolTw32vpRCAbAeY0D+L0AqNUaUw
	36KCn2UKOrqyrj5i3xvtOWLc3Zhh58LqRJScu0vlcNzzCjx1PeMjbaHhJ7lZ3dZRoaF5iNnaTul
	QcdW2plx3F9rOVrc6CYBw53G5sZ6ZUpQUR++1cQ5UOcD/CAyqnEc9J2OKQNHQRGIoTHOKXKfape
	Q33qKkEwjQ3NuOdDyqQkALpsOepow4yN7x8s/ZlU0sElKG5OLtwj5h+ED3XgYE0H6peOPeXdnKk
	W94Lvb3wu3A46oE9Wv1biks9xM39b8H8erEf9pWMexvJxZ/YXAroCMpWYxAq5bl8P8mqBGqplGC
	zMF4lukF++/D4vSVLjv8I7oYOOpccna5ZEHgWZMJEh2EySNJDEVpUsy4ntrg2TCoaQo2pdOBDdj
	jJ6cPjBVGwTV8g71I8ZHldNbVa5UacXwoOzmHfiOERqbqs0=
X-Received: by 2002:a17:903:37c6:b0:2eb:3599:aa2a with SMTP id d9443c01a7336-2f772161ed3mr112510285ad.56.1798230762366;
        Fri, 25 Dec 2026 12:32:42 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm137502355ad.60.2026.12.25.12.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:42 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 0/4] usb: gadget: f_printer: fix the requests lost when the interface goes away
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.5755-1-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com>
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

This replaces v4.  The two fixes keep their shape: the transmit request
still goes back on tx_reqs and the receive request still goes back on
rx_reqs.  What changed is what serialises teardown against the file
operations, because the review of v2 was right about that.

Changes in v5:
- 1/4: the waits end when the interface is gone for good, not when
  dev->interface is -1, because a live SET_INTERFACE takes the interface
  down and brings it back inside set_interface() and must not end a
  wait.  That came out of the review of 1/4: a wait that ended there
  reports a disconnect on a device that never went away.  The same
  patch queues the receive requests again once set_interface() has
  re-enabled the endpoints, which nothing did before; without that, a
  host write that lands right after a reconfiguration is lost.  Both
  were measured on a two-CPU guest, with the window widened by
  instrumentation; the note below 1/4's diffstat has the sequence and
  the numbers.

The review of 1/2 said the new lock in printer_func_unbind() does not
serialise against printer_poll(), which drops lock_printer_io before
poll_wait() and then reads the lists under dev->lock only.  That is
correct, and the commit message of v2 1/2 was wrong to say otherwise.
Unbind now moves the lists out under dev->lock before it frees them, so a
poller cannot see a list that is being drained entry by entry, and
printer_poll() tests dev->interface again after it registers with
poll_wait(), so that a call that was running when the interface went away
returns the error instead of the readiness of a device that is gone.  A
caller that is already asleep already gets the error on its next call,
which is why this is the smaller half of that patch.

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
it.  Where the wait lands: on the configfs path printer_func_unbind() runs
with gi->lock held, from gadget_dev_desc_UDC_store() through
unregister_gadget(), and on the driver-core path it runs under
device_lock(&gadget->dev), so a stalled copy holds up that gadget's
configfs operations and that UDC's driver binding, not only the open file,
and both are released as soon as the faulting copy returns.  What bounds
the wait is that the faulting page belongs to the process that holds the
fd, and the same page already stalls every other operation on the device,
because they all take that mutex.  That is written into the comment above
the lock now instead of being left implicit.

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
sequences and the results are below the diffstat of the first and third
patches.  I do not have printer hardware.


Ibrahim Zein (4):
  usb: gadget: f_printer: keep the io requests reachable across disable
  usb: gadget: f_printer: return the read request to the free list on
    disable
  usb: gadget: f_printer: clear the receive request that unbind frees
  usb: gadget: f_printer: report the disconnect to pollers

 drivers/usb/gadget/function/f_printer.c | 196 ++++++++++++++++++------
 1 file changed, 149 insertions(+), 47 deletions(-)

-- 
2.34.1


