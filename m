Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379037;
	b=jbjA0gIB3+cWwsxVcB/4Ibn+Mf8hSqiHrpP2pvxPjNcmiX1RV69SggXSsIUaJf0yvSH1
	 HTk+O0mFrwQnYQ7iVro3Y+/pPW1zACftgJCdzvFXPGSV5oCK+bt3MWsEri8ZnI54adRsI
	 s5s5ltc29jtG70ky1ib+gQTPugxQiKxgPY0p4GCsxvpJb89+MgnkMjpbHuzgLD+ZFDBqa
	 sDabePMAQPsZIGy/8gKv/jlIzdOx4zfBtRBGUCpq+kBLp/cWOx6w9TMDOGOetmtx/1+2V
	 j3NqsPV5bkWFgwLlwV3XrRZMmBKxNv9Ni+l9jZKv8SSFgnIcfUXTX7WV0NmReh9ij9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gl8Wv8X2mZ7Wr9DMP3aaobpbrseKow4MLrUC3DBahi4=;
	b=weaqR9Y9DziufsJYJCwmvXk1zMDOE/Q/tpVoZmD5BxZ3gfQ9fe1kPB1LBTgsq9CmlPfc
	 81Xjma4UGkMYVgDDeHta2YzruIOA/870q8XRoQmJkZ8Di2XqTHEgY98mkJF4UkPPMLUmX
	 Ewyt8I8r/wNV0cLZvpcdoPZjSajRAZQYL+hNEgcee93m3xMpq08+OcXKClvwrm3T0PUQH
	 2pRHBkRZLiz+6xdqad29/wm/SAr1r3LqqKKoyf0dvMRc02TUPBplE7std3ZAlAELc9WEI
	 2Ylx35Epgts87j2DSA4RBR7mFj4w8I8l5W0IRwvuN+4GERcX9RusKbBQdH9lwYTlrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btSNMv2Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D501606A32C;
	Sun, 27 Dec 2026 13:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=btSNMv2Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423FB1F000DB;
	Sun, 27 Dec 2026 13:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798379036;
	bh=gl8Wv8X2mZ7Wr9DMP3aaobpbrseKow4MLrUC3DBahi4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=btSNMv2Z4lP5EtKxiHiK+tMu90sqrT4xUR7p3RLQMJMSKXXDfiTzGsQaQIx0KoQz4
	 TLndbjOTp/n2h6Qk0k7c2OHlZOnn2h5qwhKTAEPtUMqJPiVshZPqO+EMU9u7nNgVS0
	 ZoQ5cKWFfZGR2I5jYgJ+eF5HxxGah7qMXaIOrEaY=
Date: Sun, 27 Dec 2026 14:43:34 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Taiqi Ding <yinshibai114@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] USB: serial: kobil_sct: serialize interrupt OUT
 writes asynchronously
Message-ID: <2026122749-girdle-recolor-6560@gregkh>
References: <179837705111.4844.8443341294002002759@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179837705111.4844.8443341294002002759@gmail.com>

On Sun, Dec 27, 2026 at 09:10:51PM +0800, Taiqi Ding wrote:
> kobil_write() submits port->interrupt_out_urb in a loop separated only
> by msleep(24) and returns immediately after submitting the final chunk,
> while kobil_write_int_callback() is an empty stub. In addition,
> priv->buf, priv->filled, priv->cur_pos, and port->interrupt_out_urb are
> not serialized across concurrent writers.
> 
> If the previous interrupt OUT URB is still active (for example, on a
> slow or NAKing device, when bInterval exceeds 24 ms, or across
> consecutive writes), kobil_write() overwrites the active transfer buffer
> and resubmits port->interrupt_out_urb, triggering the "URB submitted
> while active" warning in usb_submit_urb().
> 
> Convert write handling to a non-sleeping delayed_work state machine
> protected by port->lock:
> 
> - kobil_write() only validates state, appends to priv->buf, and
>   schedules write_work once a complete APDU block is buffered, returning
>   0 when a write is already in progress. It never sleeps and keeps debug
>   logging outside port->lock.
> - kobil_write_work() runs in process context, stops and later restarts
>   port->interrupt_in_urb for half-duplex adapters (Adapter B/K), copies
>   one chunk up to port->interrupt_out_size (skipping invalid <= 0 sizes),
>   and submits port->interrupt_out_urb with GFP_NOIO.
> - kobil_write_int_callback() advances to the next chunk after the
>   existing 24 ms delay or finishes immediately on completion/error,
>   aborting remaining chunks and avoiding read URB restarts on teardown
>   errors (-ENOENT, -ECONNRESET, -ESHUTDOWN, -EPERM, -ENODEV,
>   -EHOSTUNREACH).
> - kobil_close() marks the port closed under port->lock, poisons both
>   interrupt URBs, cancels write_work synchronously, resets write state,
>   and unpoisons the URBs so late writers or callbacks cannot leave an
>   active URB on a closed port.
> - kobil_port_remove() clears driver data and marks the port closed under
>   port->lock before cancelling write_work and freeing priv, preventing
>   use-after-free when concurrent ldisc writers race with disconnect.
> - kobil_write_room() reports remaining buffer space only while open and
>   idle.
> 
> Reported-by: syzbot+2f8a2038faa905b92ff6@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/all/93f47100-892a-4cc2-ba5f-8c10e26dbf08@mail.kernel.org/T/
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
> ---
> Changes in v2:
> - Replace the per-port mutex and wait_for_completion_timeout() with a
>   non-sleeping delayed_work state machine protected by port->lock so
>   kobil_write() never sleeps in atomic or console contexts and does not
>   stall uninterruptibly per chunk.
> - Clear port drvdata and priv->open under port->lock before calling
>   cancel_delayed_work_sync() and kfree(priv) in kobil_port_remove(),
>   avoiding mutex destruction and use-after-free on disconnect races.
> - Poison both interrupt URBs and cancel write_work in kobil_close(),
>   and expand the teardown error filter (-EPERM, -ENODEV, -EHOSTUNREACH)
>   so late writers or callbacks cannot restart interrupt_in_urb on a
>   closed port.
> - Move debug logging outside port->lock and update kobil_write_room()
>   to reflect buffer availability while idle.

Please slow down and do not send patches so quickly, and again, test
this on a real device.  Make this 1 patch a week at most.

greg k-h
