Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282720;
	b=yz9zSWiy4Sl6nhva38Li14zFFRYcemMInnepT2eF8mdgXHcBYqqk/3uhjcgpbjcEcTxN
	 Km2BhN57klsn2i3kGRXkJL2QDYGM1C4F/85/wU15VIS7YkZW3NgJ4xVdu9wlhVprqTc4c
	 N+5dIBJcmWKnjQXEygKX31WWzEK0Z22kW4dO0uI5RBNleZ4xWodf7OzFnkGg7emVWb9uM
	 n2rW0d71C5tr1Sj8s7Q9a/xQeDhRZeWILhyVDbHbdsSyG2P+uUTrpJ0fT1LBvXOMNNVDS
	 ET67tCQTCMRtsHWynebfTtCo9/E1wP+XnTuGOzV7MI8KJ18kDKJNmI8KAp+BOxAuhmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
	b=gZh631AB1XIu0TlIuvM+cjfTK7R4+ZuSbEbfkOmqCC7JH/JPb5RC/3PJX1Ons5rJObck
	 98t+29pAMiMj2kFp9GRaByCjmcZjhMXbYg7fKWuadOpNiS0KZFcdCRf/BZZm6qEpN3WJ2
	 1TfIjp2UcFKFk1KCmLxaH45WcKBx3Pw/bEHS9+U7ebIU3Qwg629YxOqejOl7sQF0jrm0g
	 +Gqd67ZYrBkKghkauKEb9fsIkQ+FEuIZPzl29oF3+vvD1RAoHYCvNwXxUDuTXBnMgaqnB
	 zbay1bZ5fWHlHNTJB9CH7oxt02ZHcNJfAE4x08payHUwLobE32JatoUILb4nv11203Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHDyoErZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6C2606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 21:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHDyoErZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so8256450eec.1
        for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 13:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282719; x=1797887519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
        b=lHDyoErZzVgEAXGw/UosfS8wWDIRzgx7KZA1PYSoxto/WlaoxtVFnWh5oiwpIQZXpa
         7W2l5ntgmHwVVNr0g5QGk2xf4YGNI4LGfU2+MiPnXz3qxYEtHQSYak0PDp7hvq2raCuD
         P0UlH9hq9m7fvSyjqFWeFNLu3RMk8C0nOVMLhrldjewk9bHjTyHdw9Kje06ELxweb1VJ
         7qlHETBccU96Z906LHP8y/6AUCpYExY08NptHvsx9TNLKm2QVjGoVnoJDP4xec6LtMnN
         DYomeHRltUUGd8sIO/qi1MZlKLuBe6AgxfCWTqK685liwjtSU1xFFStLMcFlXuNEveYc
         LvPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282719; x=1797887519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1eoemevOPKn2mcI7okk+gvnPnV2w6Q46OsdHrMImlE=;
        b=zQqd7laD1qRrm9T/X1acSlQHs0Qc4giVbK9qSDseCklcHCTmYESMn6eP8YGIHC+IbW
         V3xrFaQUxZaHvDBN3uHjSQY7Vpa78QRwrK1gF5Cf6lqL1AfBQnUGASlMSXgamndUlDKt
         vVI66WbB4v1YeOi/poeroNQDhhMu1EEHQaPMEhGb9Q+HnGDDioAC0Dc5V9Q1MOwQDPjN
         GpQo5OrWAp9S3nPrBz9nZaF0PXM9fLx0061Bjux0Fpp0khnczQDlg+xcyWEcRjE44fp8
         E+0AtyYcx0Y/nJaL4iyQ/cSCny2t6rzvA5HrljPFQ7PDBqwvnFdI+5cOnL/VaYSjBtjx
         Pc6g==
X-Gm-Message-State: AB4q+uH8pq7yblQZVYzFaRFr5r5AoABZoHpU3Rk9ESWyNvAZeXLy40UD
	71ltff2kc/VcKPlwqaWZg7N03ouezUSJwBfbOWdrwvIoB/kVEZRQLR4F
X-Gm-Gg: AZFdTZcngDa/dJtCXHljBJpyPRACIzYox1Ya6N+bikQ1QZWmSVFYLbclghWgsbRzlLs
	GevhFHOd5pSqTvkGmoSmT3vSvZ9hWoLy0HEDdfUdTr5YmvIqCsEpVW3+czrFQ7xLWWoPFBQWjWz
	UtyFUCulmpHznB367YBlFIFOma3jELcTOjY+7Ej78gHSUOday0pfX6RO+ehrBjVPwxim7wufMSf
	BQkisWAm4E6WtvtQbvBiILXcH2vao9N17SwNspVIbl6G53L5xZWhqdfEPhrMce/HJ5hkTYdEWjf
	ew/RvEjuJFS9WIH0FK/1uFpjgfMoOYEQFoyhMizhPtnATLDv1MsYWVrXe1BfFN4xF2WSuAcVh4g
	IAwaCh8WHjJSxUdYm5El51VuwMNbCNZVfcizMY5901yiqJHEf73DCH002927PhTLGAwWtRDFKDF
	ozCrzELDraKeNJ6TpgkKRnjKzX158q4uf9/aMltD/iOlRgMYhwr4gwVAneGCTjj40VJfdfK8RP4
	bWiyDreP4Pn7YRWcT/Mp3MkhGcWRkFA0XQhz+4UyqY56G4LvHeNc4pN89dgJ7Jg8mrmFBLsJA+m
	ZLpqJttFPCF+5+BE3xJKZM3sA5emHyjU7HoyTT8mj1t53+70ItvJ8Hiyv73B9nakJgDDNjXDL1P
	RIdHN8G2o9Q1H0Keh7p8H5SRIVYzSHDxPTP+mSsMVDeLI6s4V1z6Xd9Y0UB+7J0S6mng=
X-Received: by 2002:a05:7300:f694:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-389fc936443mr8719728eec.19.1797282719057;
        Mon, 14 Dec 2026 13:11:59 -0800 (PST)
Received: from fedora ([187.120.159.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm48171061eec.18.2026.12.14.13.11.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:11:58 -0800 (PST)
From: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-usb@vger.kernel.org,
	sashiko-reviews@lists.linux.dev,
	trintaeoitogc@gmail.com
Subject: Re: [PATCH] usb: gadget: midi2: disable endpoints in the disable callback
Date: Mon, 14 Dec 2026 18:11:50 -0300
Message-ID: <20261214211150.23784-1-trintaeoitogc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-268142@kernel.org>
References: <sashiko-outbox-268142@kernel.org>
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

> > diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/function/f_midi2.c
> > index c02d6f11be14f..f285e6ea2dd40 100644
> > --- a/drivers/usb/gadget/function/f_midi2.c
> > +++ b/drivers/usb/gadget/function/f_midi2.c
> > @@ -1453,11 +1453,24 @@ static int f_midi2_setup(struct usb_function *fn,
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
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> > +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> > +	for (i = 0; i < midi2->num_eps; i++) {
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> > +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> > +	}
> >  	midi2->operation_mode = MIDI_OP_MODE_UNSET;
> >  }
> 
> [Severity: High]
> Can the new f_midi2_usb_ep_disable() calls race with concurrent
> usb_ep_queue() calls from transmit or completion paths?
> 
> f_midi2_disable() disables all endpoints without locking while
> midi2->operation_mode is still active, and usb_ep_disable() clears
> ep->enabled only after ep->ops->disable() returns.  A concurrent ALSA
> rawmidi write can pass both checks and race with endpoint disable:
> 
> CPU0                               CPU1
> f_midi2_disable()
>                                    f_midi2_ump_trigger()
>                                      process_ump_transmit()
>                                        usb_ep_queue()
>                                          dummy_queue()
>                                            /* ep->desc != NULL */
>   f_midi2_usb_ep_disable()
>     usb_ep_disable()
>       dummy_disable()
>         ep->desc = NULL
>         nuke(dum, ep)
>                                            spin_lock(&dum->lock)
>                                            list_add_tail(&req->queue, ...)
>                                            spin_unlock(&dum->lock)
>       ep->enabled = false
>   midi2->operation_mode = UNSET
> f_midi2_unbind()
>   f_midi2_free_ep()
>     usb_ep_free_request()          <-- WARN_ON / use-after-free
> 
> On dummy_hcd, dummy_queue() checks ep->desc outside dum->lock and then
> queues the request under dum->lock, leaving it linked on the disabled
> endpoint.  When f_midi2_unbind() frees the requests, dummy_free_request()
> hits WARN_ON(!list_empty(&req->queue)) and triggers a use-after-free.

I spent a lot of time attempting to reproduce the possible bug appointed,
without success.

I applied the bot suggestion:
> Setting midi2->operation_mode to MIDI_OP_MODE_UNSET before disabling the
> endpoints and synchronizing usb_ep_queue() against endpoint disable would
> close this race.

test with my previous repro.c, and the use-after-free is still fixed.
So, I will send a v2.

thanks,
guilherme
