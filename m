Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796807594;
	b=xBK1vxhECT5Us2zDAkBL4tEFpJXVtqFNfpav2simA/b6KCm3nPWA6Hc7SpoOshrdG0A0
	 uE+Gzc5JNP73ktIFHxJ8sdItcN5GWxcnX6/6euV2eoaylBkvy1klNUS0ungd9ebaPg03l
	 a2dxCZ3FH0UziQ4Uv9nmj3tmT8o9Mx9uh9X/wP87cfTgV8zOa6Zdt25U1bp1wV2foee24
	 197Jf6iGrghofu3TWdsa3GIGx4eXsknQyy1C+fU4VOW/S5lES+oUu0EV8sitvj5dmDXEW
	 btf3uGdQGA3Ma60Z3H77j5bEzSXbX/z46R18CNha6LoHuytGL0/CkRls92A+bL7c/nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
	b=EY7LrB+dVYm1iWuDBvWfSnq8TRBg1n902WoUsLMmXWQmI/oHpIC/2weJ2OUcLEoEJF7M
	 NrYB9XMmeYGrdQc1IxZPFFyXEV6JrNDXGcThfB6TwTog8uiIxDIhcjE0pwfiBVxeMvkLc
	 3Jf5m+bmeiQVU8T4ydA3N7D+Q5OyFuqnlMMzzDlMy+/EkY4LXJV4sz2fsXWdZnZ4sbgvO
	 u7HZ6T8zPQdAPgvZpm8ilAwDZ/y6ANNxWNEBO5R98cZhbZodJtjIJQQD77ZbKun9iAIUB
	 tz220NbWut8ifqnbkj5Z4UgPr1SugTwFJ7Ix7JpOEHMyvg/v4pynAOLvifd+NPnL4ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BBvOtEbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B363606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B363606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BBvOtEbh
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so883087a12.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 01:13:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796807592; cv=none;
        d=google.com; s=arc-20260327;
        b=mpqmJu2PNo5/Th8Ae+v5SnbTSr3cECiySPIJmXbF+CdJ9Bbukv3iXk0vPlMK0HyDpZ
         5QigbbBzGeWjYsOJYbyN13loHS3S4yDnFUnfypX3WAA4LaIhkOYpDYLvTp/EVs95oEjB
         ygyyQyO8Q0y2mzy3qvMYXzJvsJf+H7J3JkUpf0TDt/NKQWzW14fOvXnyXDUvO8b/ltzW
         YCBhjoA1E206VZ24swXmiumzzZUviWXKJazkH5gVJtm+dndu3nMq+vq9hPal/DWBjrxE
         0bmDNHwb3IB9zaX9sRu0UmLPdug7URxqjbSjOlN0RMvO1QWlanzVshuKc17g/VuAxkjL
         N7Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        fh=W2tKYX/3lz4B9SVxJMiKSWwUDBCQo1x62UDIcaVY7jQ=;
        b=XideXOVjqUqv50rTz32J1zwfo4xwefbMZVHNmNRObPadDPGQAhaTikMbrNHoGA6/NQ
         sB+X7e0BBlzmVLm9WIQ76A/Y2TiMb5uwSHqKhQqHOdmbUbVfhGmEt5+WkaP+2jhh6vsZ
         M2AX+7LvGOXdvStleJU430s28UHg5xrg8ysVNL43Sjc2IoNALG/NYXtmOQpbJ5HBPAtD
         T847/d3KynDiXuHoGZGUBUBciqSPKxDSPS/gIXb7JLjVdkM6IknotcK2CLyxEmbQb5dV
         I5tNw1EHhyWoTcfsNU3FT9+k/kc4zTcPHondf0rZbTn5jrScce8NkydfCNdQv9jMET6I
         xn/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796807592; x=1797412392; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        b=BBvOtEbhRFJjsnjCyxas7MHxXaSpRsjBXYWhp6Ny4KG+KXgvz1h8pCAz7hhJPcip+k
         rf26a7b02nRG+62w/Qb1TAzE+yiud+AjmL+Ypz6icB9RMB7P4ntWvGWjX6lzN4+we4AK
         LZycFnDX12UH2HRfQeqWYPsFCot/aO4o4Fduk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807592; x=1797412392;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3wKpInyWbYXe7YrkDy7cNSQKmhO35H3XMcpKNjodD8=;
        b=F5JFoM04LjLpPehNFj8qtTXA4LlwVvgsxWkaezHNFssnhECVtLasBzfBxnKEvtyfcU
         sqVsa8MXg9WlSP2yfeMPBonoheCSqbGGriXALGigV3hmw6L+RGkeU1xc8bWGOn+conmt
         Kti0rQV8n4AImZacyxPqGqWc06GWKahEX+AunSr+6gGJRNgLuwU3uYZ4opu+fhQEeXu1
         HfAkVxO0Ybv2YjDDrP/rLeHixXHKXLUxd8bu/L7vkTzc9SDuBrR0y8vjtdazrDQLwb8X
         9NE7xaobZpUMfwjl07b+UhewNwCQsx8r+YHYk5QmFK/nxyRRJeu4OzwAv27meV4tayYY
         SOJw==
X-Forwarded-Encrypted: i=1; AL+hErGPYbRs9/bfEhD5X7ELA5xbJ7b758CB67pxwZPjCdwZ97kbG8spvjDdYBd1xJPLA7x9LtbEUeZdi/Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ9hpoE6riPZ2qkwsQ7RbDCawDJNMk/FGncePyX21a2SA66Qyn
	qoYXDXG/H3AsET47v4CyZyU6tDD7zBHQe/IE/7poW6pKWLVdmxovXbx7R+Tk8Op9XzG7OCt26kP
	h2tti7F3sccuofBv0GQE9/m1HdXh6LxMldXLe4ToEiw==
X-Gm-Gg: AZFdTZf1r+hOg1W/NPfVoEyuVNhrz9y43isuwLGyPhWAyHY/OFAwXBKA0wUlxWkRGdM
	PgVc+OFODPvPm0dSSgSG8fUaHKlUdr50ilmkx1kIU5UV3g8F0wjSPyCA8fLhiLOtbFnmUQu28iD
	HfOH53BzLqnGDtvETFNV/R6bd8I7nZZoJJZihZMR32UjMOV2QkwlJB7KDDfS9pWD/EghsLKJBKV
	EQyDtJ8gQjCEB0c8MPQpvBtYDSq1LLvQRTf1ChWj2vNYCDTDg2IjRFpiiglPmCLs0jjlMJvlVKc
	fLD8pV9Zech9HFNPvn78FkSivlyzpqNr5TnyIMO1NYcawpE/JVPNwTZJR/dVtDmz2lR4UAEO+DO
	ZaIN2cChSHEL3Gdz99UBXs8AXRIkcMrfxBj7VQICVOTYlh4s0cltc7mja1zXOqsengAoQo9yeuP
	S8v4zjMNAlSIJ49pESRgOPKBbqR67RvS8BtJG5Kl99A4z7lHqI8IYddDs=
X-Received: by 2002:a05:6402:3510:b0:6ba:7eb0:a289 with SMTP id
 4fb4d7f45d1cf-6be65dfbdacmr1016003a12.12.1796807591718; Wed, 09 Dec 2026
 01:13:11 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209075017.932393-1-piyus@iiitd.ac.in>
In-Reply-To: <20261209075017.932393-1-piyus@iiitd.ac.in>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Wed, 9 Dec 2026 14:42:58 +0530
X-Gm-Features: Aa3M54qMMgHeDs4SSFn6KWwFP5EAqI0O7EPGZxdLDqRSGZrZalPUDVJ-m-XG6-Q
Message-ID: <CADq=QSwQy-9Ex6FptpbJkJHGsbbvNrCGH8i1Xsv0+DfGzP5KQA@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: f_ncm: keep each NTB within the skb it was
 allocated in
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	Jim Baxter <jim_baxter@mentor.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Another patch that fixes this problem is already there on lore.
Withdrawing this patch.

https://lore.kernel.org/all/20261129133609.403044-1-dreams200260@gmail.com/

Apologies for the noise.

Best,
Piyus

On Wed, Dec 9, 2026 at 1:20=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> ncm_wrap_ntb() allocates an NTB with alloc_skb(fixed_in_len), the size
> the host sets with SET_NTB_INPUT_SIZE (2048 to 16384).  Whether the
> next datagram fits is checked only while an NTB is open, and against
> the current fixed_in_len, so after the host raises the size the open
> NTB takes datagrams until its skb overflows.  The first datagram of an
> NTB is not checked at all and overflows when the gadget's MTU has been
> raised past the skb's size, 3776 bytes for an input size of 2048.
> skb_put() catches it:
>
>   skbuff: skb_over_panic: ... len:4558 put:1514 ... end:0xec0 dev:usb0
>   kernel BUG at net/core/skbuff.c:215!
>    skb_put (net/core/skbuff.c:2661)
>    ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1110)
>    eth_start_xmit (drivers/usb/gadget/function/u_ether.c:546)
>    dev_hard_start_xmit (net/core/dev.c:4086)
>    sch_direct_xmit (net/sched/sch_generic.c:411)
>
> A USB host can panic the gadget this way on its own with the default
> MTU; the cdc_ncm host driver does it when rx_max is switched between
> 2048 and 16384 while the gadget is sending full-size frames.
>
> Drop a datagram that does not fit in an empty NTB, as the driver did
> before an NTB could hold several datagrams, and send the open NTB when
> the next datagram would not fit in its skb.
>
> This was found with syzkaller driven by an AI agent; the fix and this
> changelog were drafted with Claude Code and reviewed and tested by us.
>
> Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> ---
> Tested with KASAN on d70570cf8003, gadget and host in one VM over
> dummy_hcd.  Before, skb_over_panic in 2 of 2 runs with the cdc_ncm host
> switching rx_max, 3 of 4 with a usbfs host raising the size (the TX
> timer can send the open NTB first), 5 of 5 with a first datagram larger
> than the skb.  After, 0 of 2, 0 of 20 and 0 of 20: the NTB opened at
> 2048 goes out with two datagrams, the big frame is counted in
> tx_dropped.  Ping, UDP and NTBs of up to 10 datagrams work as before.
> Reproducer available on request.
>
>  drivers/usb/gadget/function/f_ncm.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/fun=
ction/f_ncm.c
> index 5b28b871b0f3..edcfd99fbaa9 100644
> --- a/drivers/usb/gadget/function/f_ncm.c
> +++ b/drivers/usb/gadget/function/f_ncm.c
> @@ -1030,17 +1030,27 @@ static struct sk_buff *ncm_wrap_ntb(struct gether=
 *port,
>                         put_unaligned_le32(crc, crc_pos);
>                 }
>
> +               /* A datagram that does not fit in an empty NTB is droppe=
d. */
> +               if (opts->nth_size + div + rem + skb->len + opts->ndp_siz=
e +
> +                   ndp_align + (2 * dgram_idx_len) > max_size) {
> +                       ncm->netdev->stats.tx_dropped++;
> +                       dev_kfree_skb_any(skb);
> +                       return NULL;
> +               }
> +
>                 /* If the new skb is too big for the current NCM NTB then
>                  * set the current stored skb to be sent now and clear it
>                  * ready for new data.
>                  * NOTE: Assume maximum align for speed of calculation.
> +                * The host may have raised fixed_in_len since the curren=
t
> +                * NTB was allocated, so check its buffer size as well.
>                  */
>                 if (ncm->skb_tx_data
>                     && (ncm->ndp_dgram_count >=3D TX_MAX_NUM_DPE
>                     || (ncm->skb_tx_data->len +
>                     div + rem + skb->len +
>                     ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len=
))
> -                   > max_size)) {
> +                   > min(max_size, skb_end_offset(ncm->skb_tx_data)))) {
>                         skb2 =3D package_for_tx(ncm);
>                         if (!skb2)
>                                 goto err;
> --
> 2.34.1
>
