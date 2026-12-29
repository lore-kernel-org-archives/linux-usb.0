Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545417;
	b=cMUF9Q8dEF3abRnsYFkq3zORRYMCzwwrTtQQbh6AFhqdJXyksX0dgqnfU+nMh5eVBcES
	 QOkYxyYevTpeN+eoHsTmZi1+Y8spwFEiN0Kys35u68gvqAe5DJD43+8Lex7eFCrSOOXZx
	 tFoS5gY8F7bcKlkIGypJAQ0r+aT0u3Ou4O5wBGAOQ9PgMN24wIOIhjQoE4PsdpcEiVDIq
	 KyAwn8brL+44LAg86UA+qjfeNE+zqWcsnBWPMsX89TdnqxggXU0lWoZs6sOoB4g15LQK9
	 1JbKMzPrOXAKUhKGyzrVf+IXICeBVhBXmCynaKm8dpPpi9pYVA4TmtpoWPJIYz8ZV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dJMyUUaogS/xdlqFN4m17SepD4PmpjmHRGeqXv36cDs=;
	b=PrAfe6iJMCRZmqcR1d7/0F23vfAlq97hBcXfRSzOZsX6Pa6qJkzc/jfo2TCQTYAoGCd1
	 8XJMcokJGAaF9BGhpELNBwqWFkEYR8GdB35gERd4nVHsFRyrg8U04pg2QF21PRY4WpL5+
	 SWMZWKRlBg+5qWRep8PSHLqorv6OaZD6SFjEopKkkPcDA8zG5YBheY4MYuTkYvEWROOAP
	 2uFGLQx2/VYy4NIXS1gs9PA74ZduALfRZd/mYfgfexFKc1hGuRFrahUMQsSoZin/bRJoI
	 1Neda2m79CJk60uDalEPyWnF+jI6XZ7ZaYiaEbpeghnBrOc+Oal0OuLoubgyUqxA5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9p9fhuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B00606A683
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 11:56:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9p9fhuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7969E1F000DC;
	Tue, 29 Dec 2026 11:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545417;
	bh=dJMyUUaogS/xdlqFN4m17SepD4PmpjmHRGeqXv36cDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y9p9fhuDreyUBSaHVXTapaJuiKoRfxUMzWRyH+UjvOm12CMwYxfssrV6XHkWdq6YJ
	 +7ZX4owiP8O6HpDC6FSEbUe4sawdB0GwNz41A4HY2uTBIFgrQflkmvi7Xp9nvSvZbH
	 O3/suZHvnxmd0CafplwIBRyYV9GqlMmZX+O0esAim2GieWUdz/xj3G+y6ggtL0QASt
	 bx3SJe+a/5ONworsZpV9rz9gzzKAATQj+lhvHwYrHiyxWKwkleOJMgR+p7wFBO1GYk
	 2VI/9bW0GlYTWNivCN9trUZ7OBTb5ycXHIlfhaGk745qdJ5KVNzeBp7wJzqzwjPagu
	 NR5HcN9zjVT5g==
Message-ID: <sashiko-outbox-291472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_midi2: add state flag to avoid
 use-after-free races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guilherme Giacomo Simoes" <trintaeoitogc@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229114641.211520-1-trintaeoitogc@gmail.com>
References: <20261228205047.24786-1-shivam.deolankar@gmail.com>
 <20261229114641.211520-1-trintaeoitogc@gmail.com>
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
Date: Tue, 29 Dec 2026 11:56:57 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] usb: gadget: f_midi2: mdelay(300) in transmit loops stalls
  IRQ and locks CPUs
- [High] usb: gadget: f_midi2: commit ships debug mdelay(300) reply
  instead of UAF fix
- [High] usb: gadget: f_midi2: commit message is missing mandatory
  Signed-off-by trailer
--

commit 1765f9651e0f26441e718076c3156e62dc9f202f
Author: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>

> usb: gadget: f_midi2: add state flag to avoid use-after-free races
>
> Shivam Deolankar <shivam.deolankar@gmail.com> wrote:
> > Could you add the KASAN report and the reproducer to the changelog? It
> > would help me follow the race. Which tree is the patch based on? I
> > couldn't find f_midi2_usb_ep_disable() in mainline.
> of course, my bad, I'vq should put the link to my previous patch here in =
this
> PATCH. I introduce a f_midi2_usb_ep_disable() and when we was discuss abo=
ut
> this previous patch, we talk about a possible race condiction that would =
can
> lead to a use-after-free.
> https://lore.kernel.org/all/20261214214605.33307-1-trintaeoitogc@gmail.co=
m/
>
> I create a reproducer to midi2 and midi1:

[Severity: High]
Was this patch accidentally generated from a mailing-list reply containing
reproducer code?

The subject advertises a state flag to avoid use-after-free races, but the
changelog is a raw email reply with userspace reproducers and the diff only
inserts temporary mdelay(300) calls in process_ump_transmit() and
process_midi1_transmit() without any synchronization fix.

[ ... ]

> In addition on this reproducers, I put a mdelay() inside process_ump_tran=
smit
> and process_midi1_transmit:

[Severity: High]
This commit is missing the mandatory Signed-off-by trailer required by the
Developer's Certificate of Origin.

> diff --git a/drivers/usb/gadget/function/f_midi2.c b/drivers/usb/gadget/f=
unction/f_midi2.c
> index f9fa304f83243..b39b94e0edbd5 100644
> --- a/drivers/usb/gadget/function/f_midi2.c
> +++ b/drivers/usb/gadget/function/f_midi2.c

[ ... ]

> @@ -754,6 +755,8 @@ static void process_ump_transmit(struct f_midi2_ep *e=
p)
>  		req =3D get_empty_request(usb_ep);
>  		if (!req)
>  			break;
> +		/* temporary delay */
> +		mdelay(300);
>  		len =3D snd_ump_transmit(ep->ump, (u32 *)req->buf,
>  				       midi2->info.req_buf_size);
>  		if (len <=3D 0) {
> @@ -1029,6 +1032,9 @@ static void process_midi1_transmit(struct f_midi2 *=
midi2)
>  		if (process_midi1_pending_buf(midi2, &req))
>  			continue;
> =20
> +		/* temporary delay */
> +		mdelay(300);
> +
>  		len =3D snd_ump_transmit(ep->ump, &ump, 4);
>  		if (len <=3D 0)
>  			break;

[Severity: Critical]
Can these mdelay(300) calls stall interrupt context and lock up CPUs during
normal MIDI transmission?

Both process_ump_transmit() and process_midi1_transmit() are called from UDC
IN completion callbacks (f_midi2_ep_in_complete() and
f_midi2_midi1_ep_in_complete()) right after put_empty_request(), so every
completion busy-waits at least 300 ms in atomic context even when idle.

They are also invoked synchronously from f_midi2_ump_trigger() on writes to
/dev/snd/umpC*D*.  In process_midi1_transmit(), mdelay(300) runs before
every 4-byte snd_ump_transmit() read, allowing an unprivileged rawmidi user
to trigger multi-minute CPU lockups, watchdog panics, and RCU stalls.

Because each delay runs after get_empty_request() releases midi2->queue_lock
with an unpinned usb_request, these busy-waits also widen the request
use-after-free window against concurrent f_midi2_free_ep_reqs() teardown to
300 ms per loop iteration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229114641.2115=
20-1-trintaeoitogc@gmail.com?part=3D1
