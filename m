Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900250;
	b=tG/MxACf48ET8ehnQywa9FVONKwoVH2TRaVVZF+vlJoaTl0ltOP9Iy+swr4lzzFWgQgn
	 zGnvELfTFLVZ9XlJXC5ph7nXAJOm6cUOoYNPxCs6iBpexO75XKG9KSU+epZpZ/1khZrEt
	 GDrsiI6cpc86dyCcWQ1JKk0Wo8HD+jubRAZ03okwOaQaYwQIvCxzRjjdN5rkSUoRBu5P/
	 uDemBfsCYzMaea+aN6gvz+T/UR77bd9luM22Mi/BOXEdWtfBmkbdVuSY02oir93uppqXW
	 uz+55d/A85xgivxeRuIMpMPx1W/ndiDOJpMjk37IMRJTWgQjE1hlGOKoI5MozDYytIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900250;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=at0MBot6FkJ87I+qZyAoLIbtwgeqNKdxVty20bPXWsg=;
	b=Y7lWJmKhMcbYkwSzEcAOqSNWFCmtWIEP2Mnmo9152Oi5VyWVD33ojpqDl8tweiMK7o/m
	 ClN/7o0TEsSq7ALh168WQOPo078j6WAV1NYQIoV+pem5YgsjZGVeTy4CwM15lwPYbToI6
	 4J24I/UkjWCP/ExTxu5kseOI85C7yfBgOG3c2KKXNN/RL1uc5/Dd6FiSWqbGFtClRVitf
	 uteGMG3+DvfarNajpaic8U3mf1k39GffoTC/ZbSwp0lWP1r6jfaPHhp8wYTmIQ9NrDI3R
	 yNlmlKuWpUFbWubI8AGhcFn9V9kX3GGb0cmIAtp5xfe9qithSOkomrRqpCl8MElbsXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7RAD9KG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F027606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 00:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7RAD9KG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B3811F000D9;
	Tue, 22 Dec 2026 00:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900250;
	bh=at0MBot6FkJ87I+qZyAoLIbtwgeqNKdxVty20bPXWsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F7RAD9KGVGWf2ivr6FI2qDw5pk92EB7QnkZfl6ahnX3euOYwjgxz+YS/ETV8MrNzO
	 LPgLl9uAxjQ1SrkhZqZjhCxg+rR7smajxOzKXjwvoYes5yTt1xUPrtSZ4jy1vQH28d
	 EtcxcglboI1nwMXuHPBXS7xA3nxvFb/DACpQlKB+bhj4xvIvlmDaiWVWqydg7kIUVS
	 dKKAiauclzkKqLSon0zsjTcRtWxNSbVTbuNjsJUp2Vznyrcqh/erHZIl6uvohAq0Yq
	 6Q0+2FFUPG2SRCrIHHZJ2fhp3Tm6NAnHIv2Kzv6gy4JoaQrNsg2QJItLpsiWn1IxuD
	 ZzMitCPxzJw6w==
Message-ID: <sashiko-outbox-283565@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: uss720: release asynclock before unlinking
 URBs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179789966362.243262.3902460585785971597@whu.edu.cn>
References: <179789966362.243262.3902460585785971597@whu.edu.cn>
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
Date: Tue, 22 Dec 2026 00:44:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: misc: uss720: direct destroy_async() causes UAF and list
  corruption
- [Medium] usb: misc: uss720: detaching asynclist orphans URBs and races
  disconnect
--

commit e790782fcb0ed33bdb232e6ce2443c9c541f30b8
Author: Keqin Zhang <2024302183046@whu.edu.cn>

usb: misc: uss720: release asynclock before unlinking URBs

This commit changes kill_all_async_requests_priv() to move live requests
from priv->asynclist onto a local list under priv->asynclock, then drop
the lock before calling usb_unlink_urb() and releasing the temporary
references.

> diff --git a/drivers/usb/misc/uss720.c b/drivers/usb/misc/uss720.c
> index bd0ad7c3261d4..bea756d5ec041 100644
> --- a/drivers/usb/misc/uss720.c
> +++ b/drivers/usb/misc/uss720.c
> @@ -175,16 +175,25 @@ static struct uss720_async_request *submit_async_re=
quest(struct parport_uss720_p
> =20
>  static unsigned int kill_all_async_requests_priv(struct parport_uss720_p=
rivate *priv)
>  {
> -	struct uss720_async_request *rq;
> +	struct uss720_async_request *rq, *next;
> +	LIST_HEAD(killed);
>  	unsigned long flags;
>  	unsigned int ret =3D 0;
> =20
>  	spin_lock_irqsave(&priv->asynclock, flags);
> -	list_for_each_entry(rq, &priv->asynclist, asynclist) {
> +	list_for_each_entry_safe(rq, next, &priv->asynclist, asynclist) {
> +		if (kref_get_unless_zero(&rq->ref_count))
> +			list_move_tail(&rq->asynclist, &killed);
> +	}
> +	spin_unlock_irqrestore(&priv->asynclock, flags);

[Severity: Medium]
Can moving rq off priv->asynclist here orphan an in-flight URB or let
uss720_disconnect() miss active URBs?

submit_async_request() adds rq to priv->asynclist before calling
usb_submit_urb().  If kill_all_async_requests_priv() (for example from a
get_1284_register() timeout) runs in that window, usb_unlink_urb() returns
-EIDRM as a no-op because urb->ep and urb->use_count are not set yet:

CPU0                              CPU1
submit_async_request()
  lock(&priv->asynclock)
  list_add_tail(&rq->asynclist)
  unlock(&priv->asynclock)
                                  kill_all_async_requests_priv()
                                    lock(&priv->asynclock)
                                    list_move_tail(&rq->asynclist, &killed)
                                    unlock(&priv->asynclock)
                                    usb_unlink_urb(rq->urb) -> -EIDRM
                                    list_del_init(&rq->asynclist)
  usb_submit_urb(rq->urb)         <-- active URB orphaned from asynclist

Because the -EIDRM return value is ignored and rq has already been removed
from priv->asynclist, the submitted endpoint 0 control URB can no longer
be found or cancelled by later timeouts or uss720_disconnect().

Similarly, if a get_1284_register() timeout drains priv->asynclist into
its local killed list and is preempted before calling usb_unlink_urb(), a
concurrent uss720_disconnect() sees an empty priv->asynclist and can
return to USB core while the first thread later calls usb_unlink_urb() on
the disconnected device.

> +
> +	list_for_each_entry_safe(rq, next, &killed, asynclist) {
>  		usb_unlink_urb(rq->urb);
>  		ret++;
> +		list_del_init(&rq->asynclist);
> +		kref_put(&rq->ref_count, destroy_async);
>  	}

[Severity: High]
Can this loop hit a use-after-free on rq and rq->urb, or corrupt the
unlocked killed list, when usb_submit_urb() fails?

submit_async_request() publishes rq on priv->asynclist before calling
usb_submit_urb(), and on failure it calls destroy_async(&rq->ref_count)
directly instead of dropping its references with kref_put().  Holding a
kref from kref_get_unless_zero() therefore does not prevent
destroy_async() from freeing rq:

CPU0                              CPU1
submit_async_request()
  lock(&priv->asynclock)
  list_add_tail(&rq->asynclist)
  unlock(&priv->asynclock)
                                  kill_all_async_requests_priv()
                                    lock(&priv->asynclock)
                                    kref_get_unless_zero(&rq->ref_count)
                                    list_move_tail(&rq->asynclist, &killed)
                                    unlock(&priv->asynclock)
  usb_submit_urb() fails
  destroy_async(&rq->ref_count)
    usb_free_urb(rq->urb)
    lock(&priv->asynclock)
    list_del_init(&rq->asynclist)   <-- mutates unlocked killed list
    unlock(&priv->asynclock)
    kfree(rq)
                                    usb_unlink_urb(rq->urb) <-- use-after-f=
ree
                                    list_del_init(&rq->asynclist)
                                    kref_put(&rq->ref_count, ...)

In addition to the use-after-free in usb_unlink_urb(), list_del_init(),
and kref_put() (which can corrupt slab memory or double free),
destroy_async() calling list_del_init(&rq->asynclist) while CPU1 walks
killed without a lock can unlink the cached next pointer and turn the
traversal into an infinite loop.

Having submit_async_request() release its references via kref_put() on
usb_submit_urb() failure instead of calling destroy_async() directly would
preserve the kref lifetime invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179789966362.243262=
.3902460585785971597@whu.edu.cn?part=3D1
