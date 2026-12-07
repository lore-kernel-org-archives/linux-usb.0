Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646415;
	b=rSUp2oi+MuOeAJ5CqKp0gAjnafKc3WIIIbsQ9iILlRcXHeeFbvu/0Xc0es3kWLHC4UBN
	 FT1o+XN08wAuMaEoWjAzXU2Az2SCMgRm1uUgrlY2FaBNeGhakS6HoODz1yT/K0ufcrb6W
	 P2XqRmrp93c0jirpQNnjinukwW4l5iWNBO8zkgqMhXq91ibQjslMxP2599EjfBZlhD5AY
	 21xp6OULdANUl9Mbft57v1QzYzj0eBAikfavfEaW31abYqyFzjkT1O0+Fwm87dbdt4663
	 6gkFwfoi9ozBLlXrnV5doj+ItzGnWFo2KAHeYiZ5xz8nGuEdsHBtMEPauOVnopqkbzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646415;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UpIm+MdWTYyZaMC0hBfX7LHI5o45DphIVHL2d4ciTRU=;
	b=pL7Lm/smDu4OE5O2fLuxvLwA/qiH7YwAQoj53gT/PNl/pTyc4W8i/WVi1O3rGLGjtgEO
	 /Vq3C3umGKVxhX1M6DMALh3yAdNpljHfrcvyuQUwoQm5+oUph5d0SJ1j/50cHnBZLyNbJ
	 jGuA/moLqPRnfDNNMHGJHDzL3bxKMVuOSaVIWi3N3RPvoZKDhWTTrqAs5Jxyf5nmKrnvB
	 cX9yVN0XbX7Y84KCdr25Tg2ps6u3yYcQ8jIgPKJO/250m7KWnn4HQuYzX/y5W4511J8Ll
	 JS1tkR8KOr1x8Nb+9GbRahU8dHOlNmIG4pdlva0AAj3X89y6Kx2VrxTfWVxGque4CzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vrbv1B12;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A7E606A336
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 12:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vrbv1B12
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE2B1F00A14;
	Mon,  7 Dec 2026 12:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646415;
	bh=UpIm+MdWTYyZaMC0hBfX7LHI5o45DphIVHL2d4ciTRU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vrbv1B12D970yOEwvv8PyhShuNg1gytOFTFqq+W6wFiT1p6bIcuYa5wRL2RfsLWmk
	 hO8PhqI3kZyKyPb2NblGPPyUgrP+R/E/H1PkvH8VovFVKmvXxEhH4BGPKQT7p+H8nY
	 S4P+hLouvLOb/5xvJkUATDlv2uWTTm4cw0g8FvpA=
Date: Mon, 7 Dec 2026 21:26:52 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: 0XJacks <zeroxjacks@gmail.com>
Cc: nkapron@google.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH] usb: gadget: f_printer: take dev->lock around the soft
 reset list rewiring
Message-ID: <2026120725-crux-antics-2840@gregkh>
References: <CAH+LAqSZw4V=Aa-U_2ydoH+fgM7sBZCJ_2i6oW+UieJQMV6Kdg@mail.gmail.com>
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
In-Reply-To: <CAH+LAqSZw4V=Aa-U_2ydoH+fgM7sBZCJ_2i6oW+UieJQMV6Kdg@mail.gmail.com>

On Mon, Dec 07, 2026 at 01:33:41AM -0800, 0XJacks wrote:
> printer_soft_reset() re-links every request list without taking dev->lock,
> while every other path that touches those lists holds it: rx_complete(),
> tx_complete(), printer_read(), printer_write() and printer_poll(). The
> reset
> runs from printer_func_setup() in the control request context.
> 
> printer_write() links a request onto tx_reqs_active under the lock, drops
> the
> lock, and only then calls usb_ep_queue(). A SOFT_RESET that arrives in that
> window drains the request back to tx_reqs, so the write queues a request
> that is
> simultaneously on the free list and in flight. The same shape exists on the
> RX
> side through current_rx_req and rx_reqs_active, and rx_complete() can be
> running
> against the same list at the same time.

Odd line-wrapping :(

> 
> A host sending the standard IEEE 1284.4 SOFT_RESET class request while the
> gadget's userspace writes to /dev/g_printer0 reaches it. With
> CONFIG_DEBUG_LIST
> the kernel reports list_add corruption in printer_write() and list_del
> corruption in the usb_ep_disable() called from printer_func_setup(), and
> the
> guest eventually wedges.
> 
> Take dev->lock with irqsave around the current_rx_req handling and the
> three
> draining loops. usb_ep_disable() and usb_ep_enable() stay outside the lock
> because they call back into rx_complete() and tx_complete(), which take the
> same
> lock.
> 
> This is a separate defect from the wrong-list read fixed by b1b2382b2df4
> ("usb: gadget: f_printer: use the active RX list in soft reset"). That one
> was a
> wrong pointer in the second draining loop; this one is the missing lock,
> and it
> is still there with that fix applied.
> 
> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

Does not match the From: line :(


> 
> ---
> drivers/usb/gadget/function/f_printer.c | 5 +++++
> 1 file changed, 5 insertions(+)
> 
> A reproducer exists for this: a KASAN and DEBUG_LIST kernel with dummy_hcd,
> a
> host sending SOFT_RESET while the gadget's userspace writes to
> /dev/g_printer0.
> I can send it separately if it would help; it is left out of this mail to
> keep
> the submission readable.
> 
> --- a/drivers/usb/gadget/function/f_printer.c
> +++ b/drivers/usb/gadget/function/f_printer.c
> @@ -918,12 +918,15 @@ static int set_interface(struct printer_dev *dev,
> unsigned number)
> static void printer_soft_reset(struct printer_dev *dev)
> {
> struct usb_request *req;
> + unsigned long flags;

Totally corrupted and can not be applied :(

