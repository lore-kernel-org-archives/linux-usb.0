Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285608;
	b=qFWccPR+NoYsP2RDvMjUPjRcDEDRSo6Egg4iLNig5sTpy9v4/2vq+s/3or6u8tIy1+3z
	 ioNTpYMDpwwUx5QNIkmzcKaugkYqF7Ww/jLxFMPn92GNNNxio10lqICvoVPcuZexAGR20
	 E60Vae0Ft64lVQR2cOSbX87FwKIqKNUKRjEAyPSLVhKJCUe9dd+KV4fJ35EP4FFQEeMyh
	 VWQBv3S/Naemb9AnRBRXyCg07PRTjxlsZW2JP6xYBkQ3IszfnexdexDpK6qqLh0jN+gYQ
	 5LGZFpIGa0eQQWZabTbQLJTpzAOUfbcIJZH3ykcMn9o6qTEH6wTj0KftqV/tW5l/gOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZy6M1UYXKTBNSaemYchCx9s7fJ+ZsodbOEUQBTcvDQ=;
	b=o1Rg4mQXL+9XbvznHjGFNFQ0sDNa8sE4ik6bZ1J0HJiLlFS7fVjfpDJIyBFzRzjXy/Dg
	 Bta7mKkCF+gsT0aMZQtAqluofW3gERQ2poY4gPYk15iGDZyTxa3/Z/XOVyzciLRRAjlZm
	 dKEGNFI41AFAVj4i7CoepZIPt9m96euNkm6d7MhIa+w/qkRBoqWaqNgLUsfFhgj+EApyB
	 z/4XlztGCCRHuacyC6yqR9HRf2H6Xmp93yWcJWCKnK+cTNsV8DGNdVMQtrhRYs0RZmNyS
	 OsUJA/d+6DZx+PsEZg9LdwAiosjeP6CKdtwjyck/9lpdKLTYNw4BAwQqIUJrAO/YmKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFalnmZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AD8606A322
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 22:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFalnmZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22731F00936;
	Mon, 14 Dec 2026 22:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285607;
	bh=qZy6M1UYXKTBNSaemYchCx9s7fJ+ZsodbOEUQBTcvDQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KFalnmZwXoWFuSwfUvVOzYpAUF6b/Dkzq6FSsmrWlZfbDYCG1Ox2oDcY71lKXtSWm
	 sQ1Y8J88kw5frOrpzCeowX75DvapWi6/7aWrM0jZwNgscNRv9rS7ZSOCeZRWqwfP9a
	 yzA4SdS4Mim/eoKfrQ+0emHc6KWkCmQcxu1H18Y5QRZSUKxjp2yINZOzDzekhXG6IC
	 y89oc81X5X6hN90EBTOjEF/wu6G/DV/h3DV4PyKiHqnQDF03gX2V6X9yx32WkylmnU
	 nhFscUjsDzfnh9x0KmBTBlynOEHQfvmDo+utwst+QHjrG9e+9q9dCnQFYjvIsqo+on
	 bowvB/KCbSDSg==
Message-ID: <sashiko-outbox-269517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2] usb: gadget: midi2: disable endpoints in the disable
 callback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Giacomo Simoes" <trintaeoitogc@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214214605.33307-1-trintaeoitogc@gmail.com>
References: <20261214214605.33307-1-trintaeoitogc@gmail.com>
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
Date: Mon, 14 Dec 2026 22:00:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: gadget: midi2: race between f_midi2_disable() and
  usb_ep_queue()
--

commit 40e31cfcebbe881937532b12b1eb693b6c3b51f0
Author: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>

usb: gadget: midi2: disable endpoints in the disable callback

This commit adds a helper to disable the MIDI 1.0 and MIDI 2.0 USB endpoints
in f_midi2_disable() after setting midi2->operation_mode to
MIDI_OP_MODE_UNSET.

> diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/f=
unction/f_midi2.c
> index c02d6f11be14f..295f8cb5c012b 100644
> --- a/drivers/usb/gadget/function/f_midi2.c
> +++ b/drivers/usb/gadget/function/f_midi2.c
> @@ -1453,12 +1453,26 @@ static int f_midi2_setup(struct usb_function *fn,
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
>  	midi2->operation_mode =3D MIDI_OP_MODE_UNSET;
> +
> +	f_midi2_usb_ep_disable(&midi2->midi1_ep_in);
> +	f_midi2_usb_ep_disable(&midi2->midi1_ep_out);
> +	for (i =3D 0; i < midi2->num_eps; i++) {
> +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_in);
> +		f_midi2_usb_ep_disable(&midi2->midi2_eps[i].ep_out);
> +	}
>  }

[Severity: High]
Can f_midi2_disable() race with concurrent usb_ep_queue() calls from
transmit and completion paths?

f_midi2_disable() updates midi2->operation_mode and calls usb_ep_disable()
without acquiring midi2->queue_lock or synchronizing against active
transmit or completion handlers.

In the write path, snd_rawmidi_kernel_write1() drops substream->lock before
calling f_midi2_ump_trigger(), so a userspace writer can observe the old
operation_mode and enter usb_ep_queue() while usb_ep_disable() runs.

CPU0                                CPU1
                                    f_midi2_ump_trigger()
                                      sees MIDI_OP_MODE_MIDI2
f_midi2_disable()
  operation_mode =3D UNSET
  usb_ep_disable(ep)                process_ump_transmit()
                                      usb_ep_queue(ep, req)
                                        dummy_queue()
                                          checks ep->desc !=3D NULL
    dummy_disable()
      ep->desc =3D NULL
      nuke(dum, ep)
                                          lock(&dum->lock)
                                          list_add_tail(&req->queue, ...)
                                          <-- queued on disabled ep
    ep->enabled =3D false

Because usb_ep_disable() clears ep->enabled only after ep->ops->disable()
returns, the concurrent usb_ep_queue() bypasses the !ep->enabled check and
links req onto the disabled endpoint's ep->queue on dummy_hcd.

Already-running completion callbacks such as f_midi2_ep_out_complete() and
f_midi2_ep_in_complete() can hit the same race, because usb_ep_disable()
does not wait for active callbacks and they queue requests without
synchronizing on midi2->operation_mode.

This strands the request on ep->queue and, when f_midi2_unbind() later frees
requests via f_midi2_free_ep(), can trigger WARN_ON(!list_empty(&req->queue=
)),
corrupt the list, or cause a use-after-free.  Synchronizing operation_mode
updates with transmit and completion queueing before disabling would close =
it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214214605.3330=
7-1-trintaeoitogc@gmail.com?part=3D1
