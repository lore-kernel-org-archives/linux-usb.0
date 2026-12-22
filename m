Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973062;
	b=cjOkU/Mj/6McYvMLk7ETuy9L8kRaJgfntixemSpw5k/6fvuoMSJc8E/3Q2eQ84bemHUc
	 P60UTuyp+2wlcryFS/1n1fHua/gazuFOfxQgufZd9oij+9A4v7/oxcQhPJGvZ9aepUjxP
	 1xVD1Ylfd5MAlaodxEsUu9Ik3jS2IHEIzWIRKXpotNu5A4+VLa92JCCAWmm/sSwYbQDi/
	 VqCB4zakhtbEYeUAg6apxq/Og6AL92Ccz8mUu568d/7i4YjRlVrr+KsVxIr4Upf0Z+yEt
	 0wKUK9u7Y/ehLgVuEW16xV3PjhMUSlG6HXWv6xSGPvZ94f7HRtMY1gNLLv8Gk5gFxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973062;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B7f3uZ2AODU+w6+qOk7dEULuC2ladwVekGKSQkp/DCQ=;
	b=tARoN9OawiGi+ppBvGMyPeR3vHjHHpXCBQeBTUREej+dlA3k5O6bfmJz5INLWe9yH2OD
	 Ew88NrBpx2WrFXt/84q/XEuVr4OgYj7jmA5qgMwELChFO6oqPgYKMDpPihFQHMXah907Z
	 uoascxHv66zVOpQXAQeRvWs+XFbqNW+/nyfYWMYkV0Bvu6vzKIsVjdUufwnIrTa4pn9x1
	 TLu3LzNNdjSbnvBwbjn0qLCHQFsPLTLkZMXNtAaQ7sB4djHng6nw/NRabp56u+vj4Ze/s
	 WkjZ/+iCdI8MkN0QL9gpAdZ2YLiFZRtOlHNHSKdyYFpApzJHmX3P0qzM3KOUP03wpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxcnsjLw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7EA606A31A;
	Tue, 22 Dec 2026 20:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxcnsjLw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9CA1F000D9;
	Tue, 22 Dec 2026 20:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973062;
	bh=B7f3uZ2AODU+w6+qOk7dEULuC2ladwVekGKSQkp/DCQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TxcnsjLwbQ6rD0caoZ+6C39+hQgZ1dd56BbJFcg4kOcQNQdy1hnsP0CgIKg3AP2ft
	 PP6v6ZtvxMCeiJr7O0dsJFmioBuma27h+Y6MzsX7CVSz5Nf0L+UgXBOeG/A+kdLeXM
	 0m4ibSDsXfwp7ZYVTW+1LnTqpAfp+h6bK8Jnpflixnr5vHT0adKJcC0AWKt0UPwbNY
	 KSaYhRTGidJCLZndGNfUUMzyyW5VD4XI3nlmGz5Hla96m8LrfsZx2e7RxthVwriPmb
	 qHK1J++PLcA5jlexxZ0QKXBaxPwdBcxI/x0TS7URXA9IEDzYsfxgdEmaQgaq3kmd5W
	 IfHXSWrr6/OMA==
Subject: Re: [PATCH net] net: usb: usbnet: clear EVENT_LINK_CHANGE before
 reading carrier
From: netdev-bot+sashiko@kernel.org
To: william@wkennington.com
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
Date: Tue, 22 Dec 2026 20:57:41 +0000
Message-ID: <179797306117.179043.4604309876936842692@kernel.org>
In-Reply-To: <20261218085733.3906240-1-william@wkennington.com>
References: <20261218085733.3906240-1-william@wkennington.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not fully close the race it describes.

--

net: usb: usbnet: clear EVENT_LINK_CHANGE before reading carrier

This patch moves clear_bit(EVENT_LINK_CHANGE) in __handle_link_change()
from the end of the function to the start. The goal is that a link change
arriving during an active pass is not erased. It also adds an
smp_mb__before_atomic() in usbnet_link_change() to pair with a new
smp_mb__after_atomic() in __handle_link_change().

> diff --git a/drivers/net/usb/usbnet.c b/drivers/net/usb/usbnet.c
> index 5f39e54cca87a..99dfbbe6f80a6 100644
> --- a/drivers/net/usb/usbnet.c
> +++ b/drivers/net/usb/usbnet.c
> @@ -1150,6 +1150,12 @@ static void __handle_link_change(struct usbnet *dev)
>  	if (!test_bit(EVENT_DEV_OPEN, &dev->flags))
>  		return;
>  
> +	clear_bit(EVENT_LINK_CHANGE, &dev->flags);
> +	/* Order clearing EVENT_LINK_CHANGE before reading carrier state;
> +	 * pairs with smp_mb__before_atomic() in usbnet_link_change().
> +	 */
> +	smp_mb__after_atomic();
> +
>  	if (test_and_clear_bit(EVENT_LINK_CARRIER_ON, &dev->flags))
>  		netif_carrier_on(dev->net);

[Severity: High]
Can a link-down still be lost here, even with this change?

According to the commit message, the patch handles usbnet_link_change()
running while a __handle_link_change() pass is active. The aim is that
follow-up handling such as RX URB unlinking is not skipped.

However, test_and_clear_bit() and netif_carrier_on() are two separate
steps. Nothing serializes them against usbnet_link_change(), which applies
link-down directly from the status URB completion:

drivers/net/usb/usbnet.c:usbnet_link_change() {
    ...
	} else {
		clear_bit(EVENT_LINK_CARRIER_ON, &dev->flags);
		netif_carrier_off(dev->net);
	}
    ...
}

Consider this interleaving, starting after a link-up event has left
EVENT_LINK_CARRIER_ON and EVENT_LINK_CHANGE set:

kevent worker (pass 1)             status URB completion
__handle_link_change()
  clear_bit(EVENT_LINK_CHANGE)
  test_and_clear_bit(
    EVENT_LINK_CARRIER_ON) == 1
                                   usbnet_link_change(dev, false, false)
                                     clear_bit(EVENT_LINK_CARRIER_ON)
                                     netif_carrier_off()
                                     usbnet_defer_kevent(EVENT_LINK_CHANGE)
  netif_carrier_on()
  netif_carrier_ok() is true
    queue_work(bh_work)

kevent worker (pass 2)
__handle_link_change()
  EVENT_LINK_CARRIER_ON is clear
  netif_carrier_ok() is true
    queue_work(bh_work)

In pass 1, netif_carrier_on() undoes the netif_carrier_off(). This patch
now makes sure pass 2 runs, but pass 2 sees the carrier as up and takes
the else branch. So unlink_urbs(dev, &dev->rxq) is never called.

Wouldn't this leave the carrier reported up, with RX URBs still being
submitted, after the device has reported link down? That state would last
until the next link status event.

The window opens in any of these cases:

- The worker is preempted between test_and_clear_bit() and
  netif_carrier_on().
- The worker is interrupted on the same CPU in that gap.
- Another CPU handles the status URB in that gap.

The link-flap stress test in the notes didn't inject delays, so it would
not reliably hit this window.

The new smp_mb__before_atomic()/smp_mb__after_atomic() pair orders the
carrier writes against the event bit. It does not stop this check-then-act
sequence from overwriting a concurrent netif_carrier_off().

Would closing this need either a lock shared by usbnet_link_change() and
__handle_link_change(), or a single carrier state that only the worker
applies?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218085733.3906240-1-william%40wkennington.com
