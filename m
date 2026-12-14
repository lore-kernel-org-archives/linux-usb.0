Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237809;
	b=FHou/NHIrUEcGkdh9nEFv6vQNgmteB/ObQW3BdXf5eWXERlZFsOHWqUPOltnMP+SwRks
	 /uCJEewlV6yKDKD44Oiiw4eS0h9NCTZoGBdRVb0LjTcH846Op6CZ72x9RAhwamY+mhjAQ
	 idQBm9/uo38TrPnIGTNYGvEqm5CHpCa3e9srZqYCvEuaQoWKYK61sUUyhch7vn6onXV7f
	 ZPURuHQAM0pEi4x7A+Iaa5ydCnjiiXELocm4RaGSdW0A87EVRrm/efO9a+3ZqIj0Vty6e
	 BFSsA4do0mCcCYGJ/RGFwM7sOZh8ezcOVgiuAN2CeFA2As1ZowwQu2v08vQ0dGK+P5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PdwXu8nm6FLIWCOgqnhuYQkliiRnl+7slY7pUzPzzsA=;
	b=FM7QZxbqGUZzrbT6bhogc1W9ZKk8FGDaTQSslVXX0/u7VguvXniMqzKVvVV2ACkorO+h
	 ZmIuul/x4gUSNfaHJ817jUbTI8zInE0WMyOfK2pLn6HBvgFprhTk9odVvpxfOXRSnKu20
	 Anw1SMT/vIhgQsXJ8LkdaaeK+pZyhlVh3V4PbCKUQj34VCjT462NXhh4+oB+Pt0G2LoTa
	 re4JMvhXsP35me+aDDc6PkgG8F9XlnTJuuhLro/fC+59fCVR/xu980zVwCNkcs1OlwG61
	 zNolDY63ebzpBBi1Vz1Z3oKGYtgUdp8i79mkO84vLoWDV2OjL3a9eAn0W2sDY1k6YiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TH8bdm30;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5030F606A327
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 08:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TH8bdm30
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1AF21F00936;
	Mon, 14 Dec 2026 08:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237809;
	bh=PdwXu8nm6FLIWCOgqnhuYQkliiRnl+7slY7pUzPzzsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TH8bdm30YXhScj/h677ZyPNd38t9WK78c7Dny1L783/YBbxP8LQL8hRgAHb/58tIv
	 V8rpJ15pP2pVUVqfJztgzSLmQWpdlG1auIhCVYq58gcezWNtTDasscjNABgMqaz2xk
	 p/OgTbeAzhER/h7yFuZ9J+7rQRbxKBTBuzXrOQFKb6BoCP0jLntUGNCvx9YttI9f+E
	 9Z+oRpnT1DyJ8qwQcn18x48GkgQ4LNDwOXRjd2L9FY9k7/o0r6Q6ciJb5zMDsiyNub
	 tqv7J3ggDfPPBuNASvFe3aAgXzMiK2PAt9Ir7ncmxt2QBZAI3QZGqlTOCxStpOMBQm
	 mIIEvq62VhKtw==
Message-ID: <sashiko-outbox-268142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: midi2: disable endpoints in the disable
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Giacomo Simoes" <trintaeoitogc@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214082313.118751-1-trintaeoitogc@gmail.com>
References: <20261214082313.118751-1-trintaeoitogc@gmail.com>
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
Date: Mon, 14 Dec 2026 08:43:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: midi2: race between f_midi2_disable() and
  usb_ep_queue()
--

commit 7b93fda6f5cece4f206cbec77d69e668413657ac
Author: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>

usb: gadget: midi2: disable endpoints in the disable callback

This commit adds endpoint disable calls to f_midi2_disable() for the MIDI
1.0 and MIDI 2.0 endpoints before resetting midi2->operation_mode.

> diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/f=
unction/f_midi2.c
> index c02d6f11be14f..f285e6ea2dd40 100644
> --- a/drivers/usb/gadget/function/f_midi2.c
> +++ b/drivers/usb/gadget/function/f_midi2.c
> @@ -1453,11 +1453,24 @@ static int f_midi2_setup(struct usb_function *fn,
>  	return usb_ep_queue(cdev->gadget->ep0, req, GFP_ATOMIC);
>  }
> =20
> +static void f_midi2_usb_ep_disable(struct f_midi2_usb_ep *usb_ep)
> +{
> +	if (usb_ep->usb_ep)
> +		usb_ep_disable(usb_ep->usb_ep);
> +}
> +
>  /* gadget function disable callback */
>  static void f_midi2_disable(struct usb_function *fn)
>  {
>  	struct f_midi2 *midi2 =3D func_to_midi2(fn);
> +	int i;
> =20
> +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> +	for (i =3D 0; i < midi2->num_eps; i++) {
> +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> +	}
>  	midi2->operation_mode =3D MIDI_OP_MODE_UNSET;
>  }

[Severity: High]
Can the new f_midi2_usb_ep_disable() calls race with concurrent
usb_ep_queue() calls from transmit or completion paths?

f_midi2_disable() disables all endpoints without locking while
midi2->operation_mode is still active, and usb_ep_disable() clears
ep->enabled only after ep->ops->disable() returns.  A concurrent ALSA
rawmidi write can pass both checks and race with endpoint disable:

CPU0                               CPU1
f_midi2_disable()
                                   f_midi2_ump_trigger()
                                     process_ump_transmit()
                                       usb_ep_queue()
                                         dummy_queue()
                                           /* ep->desc !=3D NULL */
  f_midi2_usb_ep_disable()
    usb_ep_disable()
      dummy_disable()
        ep->desc =3D NULL
        nuke(dum, ep)
                                           spin_lock(&dum->lock)
                                           list_add_tail(&req->queue, ...)
                                           spin_unlock(&dum->lock)
      ep->enabled =3D false
  midi2->operation_mode =3D UNSET
f_midi2_unbind()
  f_midi2_free_ep()
    usb_ep_free_request()          <-- WARN_ON / use-after-free

On dummy_hcd, dummy_queue() checks ep->desc outside dum->lock and then
queues the request under dum->lock, leaving it linked on the disabled
endpoint.  When f_midi2_unbind() frees the requests, dummy_free_request()
hits WARN_ON(!list_empty(&req->queue)) and triggers a use-after-free.

Setting midi2->operation_mode to MIDI_OP_MODE_UNSET before disabling the
endpoints and synchronizing usb_ep_queue() against endpoint disable would
close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082313.1187=
51-1-trintaeoitogc@gmail.com?part=3D1
