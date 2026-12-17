Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531072;
	b=DA9AoneDZose9J88AqOveomAs3WO2x32TcxyM6fOEzhD4VtarqxWDSv2JRnFvZcGwVGQ
	 9j5rC6IS0pQ6Vdr3w+9Za8TJU1a4jf/Ojlp17j/ee5IR5uHw6PAdWdOKUNe5PAGypQ6tl
	 yOopPxx1k+Y5Hvz3StIodyl2G4vN6RC/noM4Gb7gkVuKDXqIHqTJYjb24/ilrENBFnrwT
	 7ZoMaUS3mltp3gT0h+KwOdjSMyNV0LJtKOAkn0POy1kzkwJ89fgF8fT6ctfpzoBOeJ7oq
	 mFaDHlrnbgOyvjQVQY28qIqzdX8kEVOymCNcxo4D3HugAU9JMXunOKhXd+lrBj6iJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531072;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gah3GoA+8SiNWn40RLglZtg/6McJF6w6tCot82Pcbx8=;
	b=FYBvcPJS3sHSXrwP2eI7iM5LPLy9d2Uw/eTXF98YqV1d2HB4RcnOgc/O3IM44u3Lf4bI
	 1qacmvV3XRnjxZ6v5/PguVHQyyjWj/Lu496RVbLEr0juCEqNutOii/JKoBXwD8V5quNvQ
	 5s7h5HiTMYBzJeQyE0XfF8brrZ9c49Y86AkdIWIK2mIQTx9WDSxycEghMxjwtI5AcDlJP
	 IgInKMUGZtrt+zFJNLYDTKfd7jxHmyXvySFkXf3Iwvl2zhEPvSUCUu5lRTWbwnk6r3jHT
	 w3zs7c4ApbztYUv8SFfnzXBG8GLdDJoBWyfBNwPFvTItMQWkGyw8bkeNlHj7GFToAfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIqa3HKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B02606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 18:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIqa3HKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BB31F000D9;
	Thu, 17 Dec 2026 18:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531072;
	bh=gah3GoA+8SiNWn40RLglZtg/6McJF6w6tCot82Pcbx8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iIqa3HKIXBQjF5t+VFW7X70srZK3zaUptYB/ql4i6j6+NNBeN8XchEDfpBOFsHsT1
	 GV7ZYmRfhnjZb9wbuelwMIkVNP6tC7VdnfgzNK34pN1N9u3Wi20sC4Lqw9e9XZM9zB
	 emy0ZDfx3uhB8kj6CumpldFG2/pbdzWTwt+XJ108G4ohGdw11iF3Y/3E3zsyyyCB3Z
	 nwj413XeoWAEOnrRQ9GOgU+V12xH2BZMYu2HEiBubgz0HnHLloIcoYE5Q12V79C7SU
	 n68tCqL7/5dlIAj2nmVzSm8XnaubfcdbfAQKknEz8QmRvd0dbDCU45VqZZ4Cu4JUfz
	 omibOipbRq31Q==
Message-ID: <sashiko-outbox-275875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_hid: free the previous IN request on
 repeated set_alt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217175938.485373-1-vineet789thakran@gmail.com>
References: <20261217175938.485373-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:11:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: f_hid: UAF and leak in hidg_set_alt() when
  write_pending is set
--

commit 8f5b06d22287fb19a2a6bd5fb1021fa9713abd0a
Author: Vineet Thakran <vineet789thakran@gmail.com>

usb: gadget: f_hid: free the previous IN request on repeated set_alt

This commit frees the previous hidg->req in hidg_set_alt() before replacing
it with a newly allocated IN request, provided write_pending is not set.

> diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/fun=
ction/f_hid.c
> index efc2e024b3fbe..1bb60ec2234c3 100644
> --- a/drivers/usb/gadget/function/f_hid.c
> +++ b/drivers/usb/gadget/function/f_hid.c
> @@ -1121,6 +1121,13 @@ static int hidg_set_alt(struct usb_function *f, un=
signed intf, unsigned alt)
> =20
>  	if (hidg->in_ep !=3D NULL) {
>  		spin_lock_irqsave(&hidg->write_spinlock, flags);
> +		/*
> +		 * A repeated SET_INTERFACE reaches us without hidg_disable()
> +		 * in between, so the request from the previous call is still
> +		 * here. Free it unless a writer owns it, like hidg_disable().
> +		 */
> +		if (hidg->req && !hidg->write_pending)
> +			free_ep_req(hidg->in_ep, hidg->req);
>  		hidg->req =3D req_in;
>  		hidg->write_pending =3D 0;
>  		spin_unlock_irqrestore(&hidg->write_spinlock, flags);

[Severity: High]
Can skipping free_ep_req() when write_pending is set still leak the old
hidg->req and cause a use-after-free on the new request?

Unlike hidg_disable(), which sets hidg->req =3D NULL while keeping
write_pending set so f_hidg_write() frees its orphaned request,
hidg_set_alt() installs a non-NULL req_in and resets write_pending to 0.

CPU0 (f_hidg_write)                 CPU1 (SET_INTERFACE)
req =3D req_1; write_pending =3D 1
copy_from_user(req_1->buf, ...)
                                    hidg_set_alt()  /* 2nd */
                                      write_pending =3D=3D 1, skip free
                                      hidg->req =3D req_2
                                      hidg->write_pending =3D 0
if (!hidg->req)  /* false */
usb_ep_queue(..., req_1)
/* next write() */
req =3D req_2; write_pending =3D 1
copy_from_user(req_2->buf, ...)
                                    hidg_set_alt()  /* 3rd */
                                      usb_ep_disable(in_ep)
                                        f_hidg_req_complete(req_1)
                                          hidg->write_pending =3D 0
                                      !write_pending -> free_ep_req(req_2)
req_2->status =3D 0;  <-- use-after-free

Because f_hidg_write() only checks !hidg->req, req_1 is submitted and
leaked.  When f_hidg_req_complete() runs for req_1, it clears
hidg->write_pending =3D 0 without checking req =3D=3D hidg->req, so the next
hidg_set_alt() frees req_2 while f_hidg_write() is still using it.

Checking req !=3D hidg->req in f_hidg_write() and f_hidg_req_complete() to
free a superseded request without clearing write_pending for the current
one would close both the leak and the use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217175938.4853=
73-1-vineet789thakran@gmail.com?part=3D1
