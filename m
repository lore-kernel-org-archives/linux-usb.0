Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334823;
	b=yGq6cu1v3QgatFkdadNfvyByDYbz0v1yRKnUbYJtzKnwOhTeHA2QgV6VeIVL+roxjAYZ
	 VCjci+Z17Uq9BhJgz+Y7ux/zCrwXieMgBcljWHhiknvLizzNt99qeQ7HAlcJSI4Z8SuLT
	 WG8kQUY+9xebghd9ekEXcikzbHzcGVnXNq9C5EQkNElmCdDMr0Sg6xzzdaLW5b6+hdehM
	 4npNYeOKu7iFFBKbTw/MkpOUrTT2/BQsFqKHNS2miOsMfgNyqoB/TrMIOHOTZX3PlqKMQ
	 xiFznNQzQYVwK0U/s2AFIp3VyERt0EYVDwVTcYMVHy+yewITtj0XhURMjNHKcsmYiGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
	b=o3K/G6gb7Aw9PQ8xOSAmkvnYBStsyZvQBTt/1bjNXOUxVd1Q/I3GKNDsCzgc3i2s1Prr
	 iPT0c40FQBqlpnJMg1kNeg/7siuRBnLs2cfNb6Az+XMCgEyScY2YjC3zz0ZnTTYH1Eyg8
	 /6wIZ2xMtKNqqr2xwXTip8awmWxBnuawDKDAwnWvHp2V9SnzsOJKuprcic9kN57dZOI6p
	 q2lcJxdhs5qC//yty5Yco1vTJebBullQm4DpdmhqLc74yAtYFfADr48EuqBOy01jvOU0j
	 uLDT3Ra8bRxS6nP2Ms0gDEjZANcqSTwpNg1hfbqcohu/8IcdfSnkHBnc9Q3CeYrPuBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvLcmZNN;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F383B606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 11:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F383B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SvLcmZNN
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso916749eec.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 03:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797334822; x=1797939622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
        b=SvLcmZNNj8qLhPrd2p7KktLF/1rDCbBPR4K8HVhSfA2RzeM3bomVKXteFusYv3mD43
         C0GicuiIG2c+h8cSgpFtKoGxpR8aq/8RajnrhjhOd3SVFoPA5i6ZdiHrK2WbrpUbdRVN
         Z3J66e/+ka+2IVNbNU+gWVWRKnPLQCtrVNwQWH6ZmyhBDD3FAyOdxl9pbF4T4x04Pdb9
         NmNSIJ8clEhfvtZI4b16YAoigjZFlh5+UjWMxcSfdVVLEi7IlletHO+CKs+Bp2ZogsO2
         SAqMXx96og/m2O6i3ixFPntWq6lugG0pEUnOTJd+dWC3LtgitbdgsLcr3poXBQRk0GsI
         fAlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334822; x=1797939622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqNCyMP3nI34aFL0ODGUQ26fvr3P3DPI4ArgxLszdpA=;
        b=TcjtDInqudQKrkkBur6Y8CnvRDjEHqesFEVGneCChsbxh1owfIatB0sDz4il4E+2EQ
         r0g9fz3Ij/brdyoRoN3xqCVlEVH9l5ToSjbE+Q/S7VwH0jhkS0KBDHlni3OF+Pl+m98u
         1sSv13Vz6FfubYLBTjuq89zNf1AaMwL0/G9h16g/xwHvkD0zh943binEToGkkzoIMppV
         2OF2TNt179MeUqf4fLA05gE9IbM8/+56/VfjZbfQYav5mTvTpJU/CplWRwQAHMUSz7c4
         ajTPDX+kMdWIEjG0jnt6k4sj5xNLrJiAawx0/gsnu2C2Yjzj+seoU+o3aZ68H98Ozmny
         lceQ==
X-Gm-Message-State: AB4q+uGyKvhCWtdyBk2v87czNAZb0K2LK+EPZ2AHP/HsFTuudT9fbd1J
	SsIfB8wPjfKve6U8mmZGWBtUFO9l6H2PuBZC5e9WEVVtVOvdkfGRK28QW4xWsTkS
X-Gm-Gg: AZFdTZcbswDbiF4o/tFA4F18B7agZ8Q0FRDXO4Ms66UjZLASKj2majSyS3nHFmTrnDr
	Mghq4zYeI/oZWTis5hET6dANQsAm6XINg4h6g0/rnhGrwZ87gJ3SawJbLKVq7pUiar7st7Hmnf+
	Azmtfv6PNfFrQKwPyMSwAuSVjcvud2v9WwiCvbMxpbPrPBxODmeaU/qiDIZ59vHuMqVyXxTfpMO
	Xn+DA0A9EBAFb910KtHZuyD1xmHVVWRqXyydKASN88jCMhctCxxaVL53z+dS/y655I/qbGIFwHq
	SWZPhw6zciNy6Jhnk5tzbNgw+V3b098KdfXydkeFQjS1ZOzACibEU9GDVl6ElBQqJe0CyZQabaO
	o9a5TVZLx/a4YHpkNEDAkJT5qa30+A4MrpJSHEzHayovKCirfW/rauAilW/ODDBqKS36Y/nVF4S
	5fpecsjrgZDSVzt1OlIfqSvX9tZckzSkKj+9plYZBBAKQj0QKzPiN9eRit7MVr8ruQfbmvApiqx
	4rW5OepVUceTD+kubQlWBP/zzSYKLvecQGomUgFVLMHPRoxO+riQeI6bZpziWnCpLJQhkHY8vWh
	eoxU0WMUOfX0Y0EYcXYM038zJGa3sYuBvrJvVKlbjkMJZm2L6lXE7bkGyLcXcWRTn/14d3fIY0R
	qL2kwJ8DDGbd2wP0y62hMPbp0Yenah7WTbSXa4F2T3ZuEJw==
X-Received: by 2002:a05:7300:3b0c:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389fc90eb09mr10892095eec.6.1797334821603;
        Tue, 15 Dec 2026 03:40:21 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm5669056eec.18.2026.12.15.03.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:40:21 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-usb@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	trintaeoitogc@gmail.com
Subject: Re: [PATCH V2] usb: gadget: midi2: disable endpoints in the disable callback
Date: Tue, 15 Dec 2026 08:40:10 -0300
Message-ID: <20261215114010.52110-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-269517@kernel.org>
References: <sashiko-outbox-269517@kernel.org>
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

sashiko-bot <sashiko-bot@kernel.org> wrote:
> > diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
> > index c02d6f11be14f..295f8cb5c012b 100644
> > --- a/drivers/usb/gadget/function/f_midi2.c
> > +++ b/drivers/usb/gadget/function/f_midi2.c
> > @@ -1453,12 +1453,26 @@ static int f_midi2_setup(struct usb_function *fn,
> >  	return usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
> >  }
> >  
> > +static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
> > +{
> > +	if (usb_ep->usb_ep)
> > +		usb_ep_disable(usb_ep->usb_ep);
> > +}
> > +
> >  /* gadget function disable callback */
> >  static void f_midi2_disable(struct usb_function *fn)
> >  {
> >  	struct f_midi2 *midi2 = func_to_midi2(fn);
> > +	int i;
> >  
> >  	midi2->operation_mode = MIDI_OP_MODE_UNSET;
> > +
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> > +	for (i = 0; i < midi2->num_eps; i++) {
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> > +	}
> >  }
> 
> [Severity: High]
> Can f_midi2_disable() race with concurrent usb_ep_queue() calls from
> transmit and completion paths?
> 
> f_midi2_disable() updates midi2->operation_mode and calls usb_ep_disable()
> without acquiring midi2->queue_lock or synchronizing against active
> transmit or completion handlers.
> 
> In the write path, snd_rawmidi_kernel_write1() drops substream->lock before
> calling f_midi2_ump_trigger(), so a userspace writer can observe the old
> operation_mode and enter usb_ep_queue() while usb_ep_disable() runs.
> 
> CPU0                                CPU1
>                                     f_midi2_ump_trigger()
>                                       sees MIDI_OP_MODE_MIDI2
> f_midi2_disable()
>   operation_mode = UNSET
>   usb_ep_disable(ep)                process_ump_transmit()
>                                       usb_ep_queue(ep, req)
>                                         dummy_queue()
>                                           checks ep->desc != NULL
>     dummy_disable()
>       ep->desc = NULL
>       nuke(dum, ep)
>                                           lock(&dum->lock)
>                                           list_add_tail(&req->queue, ...)
>                                           <-- queued on disabled ep
>     ep->enabled = false
> 
> Because usb_ep_disable() clears ep->enabled only after ep->ops->disable()
> returns, the concurrent usb_ep_queue() bypasses the !ep->enabled check and
> links req onto the disabled endpoint's ep->queue on dummy_hcd.
> 
> Already-running completion callbacks such as f_midi2_ep_out_complete() and
> f_midi2_ep_in_complete() can hit the same race, because usb_ep_disable()
> does not wait for active callbacks and they queue requests without
> synchronizing on midi2->operation_mode.
> 
> This strands the request on ep->queue and, when f_midi2_unbind() later frees
> requests via f_midi2_free_ep(), can trigger WARN_ON(!list_empty(&req->queue)),
> corrupt the list, or cause a use-after-free.  Synchronizing operation_mode
> updates with transmit and completion queueing before disabling would close it.
If we involve the usb_ep_disable() in a spin_lock(&card->queue_lock), we will
ended in a deadlock because:
usb_ep_disable()
  -> ep->ops->disable() = dummy_disable()
       -> nuke()
            -> req->req.status = -ESHUTDOWN;
            -> dummy_giveback()
                 -> usb_gadget_giveback_request()
                      -> req->complete()

And inside complete callback of midi2:
```
static void f_midi2_ep_in_complete(struct usb_ep *usb_ep,
				   struct usb_request *req)
{
	...
	put_empty_request(req);   /* <-- always called*/
	...
```

and put_empty_request is the follow:
```
static void put_empty_request(struct usb_request *req)
{
	struct f_midi2_req_ctx *ctx = req->context;
	unsigned long flags;

	spin_lock_irqsave(&ctx->usb_ep->card->queue_lock, flags); /* <--- DEADLOCK */
	set_bit(ctx->index, &ctx->usb_ep->free_reqs);
	spin_unlock_irqrestore(&ctx->usb_ep->card->queue_lock, flags);
}
```

I was think that we can remove the lock from put_empty_request and involve this
on usb_ep_disable call, but obviously the put_empty_request is called in
several others places: queue_request_ep_raw(), process_ump_transmit(),
process_midi1_transmit(), etc.

Maybe for this commit the simple solutions is just:
```
static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
{
	if (usb_ep->usb_ep)
		usb_ep_disable(usb_ep->usb_ep);
}
```

If we want to handle race, maybe we need to do this in another commit and just
me can do this as a follow task.
I would like do this.

thanks,
guilherme
