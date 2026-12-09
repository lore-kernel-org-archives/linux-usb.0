Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839690;
	b=QqEPmhu0aH+8KtFTZrxtqryr5EF6JIqG01r39XSaQrtJ02Lkzi/2EdnZOTEYaIrQAoGO
	 hBsw9nhcSXi55/RnFOjmjVSZzszd2PD9dhBSBkyuN5MoiU1rATL1NeCyusMqVrvvOboAM
	 Ch/Oph/UqABb0TjfyotOnLyVHoAwZDZf0leFAM7k4UhU2uzTiRdkwDhq7IySClpcHyMpi
	 /rcvB3QVPak91D+AepsjX/ivnXrcVifYRJTfztE6uyFgSmHs9qiioBWSWaEZRATbTocX9
	 df9VtirMm2AIsdIp6JJ15c7f2emaNjJWrHR8LrEyLJSTzi4Odl21CIIQky5+RMbbIkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839690;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EyWpYB4hE8/XE7sEAZeARqh/CDYWIj9lHI3f04f7iCY=;
	b=hxskgu7ZzsgNwzpao08mpOly4IjKCMsd6nbmwRbaFIXLR2n+AVbQ+N8TcQQ6gIhYqGDJ
	 Y30VcjuLUFgLhRbpCa7WBlNa83FH/+ZlEK23V6U3mudIUli92WVt5y6NQlp6oU4k9zw//
	 tcgY7KvU3oVzGZXXovLzrzJwH5SnOCyQaFUpBZn84kavkISvSjQhhxY80bhUH8/fqpER2
	 +Brw0hGVlsACz4vMTFki0u0hop4JejahUG22EBq777QMsplnhV3iqpIpC995LjugevPJT
	 ApGiYkHF+vw0+A2cXQMxFolXy06TkWWWONNF5MIEMr3Ibrh//E0YLwEIuLxeWJMWSPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G+sy/9wL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A967D606A325;
	Wed,  9 Dec 2026 18:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+sy/9wL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E12051F0092B;
	Wed,  9 Dec 2026 18:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839690;
	bh=EyWpYB4hE8/XE7sEAZeARqh/CDYWIj9lHI3f04f7iCY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G+sy/9wL6GpUDEegphZF0xvGVQnSb8fOQ6s3x4u1eKNTUlcss0UkzUrkzN5EYKaja
	 lgFLpir1MVCZbHdQ9jMqQW8E+6S30Qf4pGSxymSQcD6x3qM24nTse1/SLY2k5tqJsy
	 FitfkwzHckTzHemqw8yrdGN+lUVRxJJb/KB8axsVSvCf99qmTNpOWif+IoU09pr/xK
	 N/HWg6jByr7AFa5rPCO3GFNU4b7kcGC4ZF8tf+O7cF4fDZT+CEYJNW3HSm8ioS9NKM
	 Jp56oNn/q4s3iaUidUlxZx8Mdt8EPkJ4HA1JpErbVoINXvw4WfdwLqwvEWUkc4j+tj
	 ADhXrHgITcr2w==
Subject: Re: [PATCH net-next v5 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Wed, 09 Dec 2026 18:08:09 +0000
Message-ID: <179683968941.3148.11147024228776699930@kernel.org>
In-Reply-To: <20261206-fcs-v5-2-b84878a684f2@birger-koblitz.de>
References: <20261206-fcs-v5-2-b84878a684f2@birger-koblitz.de>
X-sashiko-severity: Critical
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 1 · High: 1 · Medium: 7 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] The patch makes the shared ax88179_set_multicast()
  (ax88179_lib.c) take data->rx_ctl_lock and call…
- [High] ax88179a_unbind() (drivers/net/usb/ax88179a_devices.c) frees
  ax179_data with kfree() (line 983) without…
- [Medium] In ax88179_bind() (drivers/net/usb/ax88179_178a.c), the patch
  deletes `mutex_init(&ax179_data->medium_status_mutex);` and puts the…
- [Medium] The patch rewrites ax88179_set_multicast(), which all chips
  use, including the legacy AX88178A/AX88179 that get no new features.
- [Medium] In ax88179a_rx_fixup() (drivers/net/usb/ax88179a_devices.c),
  the new statistics are incremented only inside the discard branch.
- [Medium] rx_ctl_lock only serializes updates to the software copy
  ax179_data->rxctl.
- [Medium] ax88179a_rx_fixup() decides per frame whether a 4-byte FCS is
  present (fcs_trailer, the minimum/maximum length checks, and the…
- [Medium] net: usb: ax88179: stop/suspend skip cancel_work_sync() on
  set_multicast
- [Medium] net: usb: ax88179: set_multicast work not cancelled on stop or
  USB suspend
- [Low] ax88179_deferred_multicast_write() passes the shared 8-byte
  multicast filter buffer in dev->data to ax88179_write_cmd() and reads…

--

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This adds NETIF_F_RXFCS and NETIF_F_RXALL to the AX88179A and accounts
for a trailing FCS in the rx_fixup() length checks. It adds rx_ctl_lock
to protect updates to ax88179_data->rxctl, and moves the rx-mode register
writes into a work item. It also counts dropped packets and packets with
a bad FCS.

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
> index 88dce368eacfe..520cb3c107028 100644
> --- a/drivers/net/usb/ax88179_178a.c
> +++ b/drivers/net/usb/ax88179_178a.c
> @@ -683,7 +683,9 @@ static int ax88179_bind(struct usbnet *dev, struct usb_interface *intf)
>  		return -ENOMEM;
>  
>  	dev->driver_priv = ax179_data;
> -	mutex_init(&ax179_data->medium_status_mutex);

[Severity: Medium]
Was this mutex_init() meant to be removed? After this change,
AX88178/AX88179 devices bound by ax88179_bind() never initialize
medium_status_mutex.

ax88179_netdev_ops still sets .ndo_change_mtu = ax88179_change_mtu, which
does this on the zeroed mutex:

	mutex_lock(&data->medium_status_mutex);
	...
	mutex_unlock(&data->medium_status_mutex);

With CONFIG_DEBUG_MUTEXES this hits DEBUG_LOCKS_WARN_ON(). Lockdep will
report a non-static key and switch itself off.

RTNL serializes change_mtu today, so contention can't happen yet. Still,
it looks like this line was replaced when it should have stayed next to
the new initializers.

> +	ax179_data->dev = dev;
> +	spin_lock_init(&ax179_data->rx_ctl_lock);
> +	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);

[Severity: Critical]
These initializers are only added to the legacy ax88179_bind(). Does
ax88179a_bind() in ax88179a_devices.c need the same setup?

ax88179a_info, ax88772d_info and ax88279_info all use ax88179a_bind(),
which only does:

	dev->driver_priv = ax179_data;
	mutex_init(&ax179_data->medium_status_mutex);

ax88179a_netdev_ops still sets .ndo_set_rx_mode to the shared
ax88179_set_multicast(), which now does:

	spin_lock(&data->rx_ctl_lock);
	...
	schedule_work(&data->set_multicast);

On AX88179A, AX88772D and AX88279 devices the work_struct comes straight
from kzalloc, so its ->func is NULL. Will the first rx-mode update make
the kworker call through a NULL function pointer?

  __dev_open()
    dev_set_rx_mode()
      ax88179_set_multicast()
        schedule_work(&data->set_multicast)
          process_one_work() -> work->func == NULL

This runs when the interface comes up. It runs again on any multicast
join on the interface, such as IP_ADD_MEMBERSHIP or IPV6_JOIN_GROUP.

Adding INIT_WORK() alone would not be enough.
ax88179_deferred_multicast_write() dereferences data->dev, which is never
set on this path:

	struct usbnet *dev = data->dev;
	...
	m_filter = ((u8 *)dev->data);

rx_ctl_lock is also never initialized for these devices, yet
ax88179a_reset(), ax88179a_set_features() and ax88179_set_multicast() all
call spin_lock() on it. Won't that produce DEBUG_SPINLOCK bad magic and
lockdep non-static key splats?

Before this patch, set_multicast used ax88179_write_cmd_async() and needed
neither the work item nor data->dev.

>  
>  	ax179_data->resume = ax88179_resume;
>  	ax179_data->suspend = ax88179_suspend;
> @@ -738,6 +740,8 @@ static void ax88179_unbind(struct usbnet *dev, struct usb_interface *intf)
>  	struct ax88179_data *ax179_data = dev->driver_priv;
>  	u16 tmp16;
>  
> +	cancel_work_sync(&ax179_data->set_multicast);
> +

[Severity: High]
The cancel_work_sync() is only added to the legacy ax88179_unbind(). Does
ax88179a_unbind() in ax88179a_devices.c need it as well?

ax88179_set_multicast() now queues ax179_data->set_multicast for
AX88179A, AX88772D and AX88279 devices as well. ax88179a_unbind() ends
with:

	pm_runtime_put_noidle(&intf->dev);
	kfree(ax179_data);

It never cancels or flushes the work. Once the bind setup above is fixed,
could a work item queued by a late rx-mode update still be pending at
hot-unplug?

  usbnet_disconnect()
    unregister_netdev()
    ax88179a_unbind()
      kfree(ax179_data)
    free_netdev()
  ...
  ax88179_deferred_multicast_write()  <- uses freed ax179_data and
                                         dev->data

Today the NULL ->func crash above happens first, so this use-after-free
will only appear once that is fixed.

>  	/* Configure RX control register => stop operation */
>  	tmp16 = AX_RX_CTL_STOP;
>  	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, &tmp16);
> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index b57d5be56ecec..d2a55f7d6f536 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c
> @@ -347,6 +347,20 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
>  	return ret;
>  }
>  
> +void ax88179_deferred_multicast_write(struct work_struct *param)
> +{
> +	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
> +	struct usbnet *dev = data->dev;
> +	u8 *m_filter;
> +
> +	m_filter = ((u8 *)dev->data);
> +
> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));
> +}

[Severity: Medium]
The suspend callbacks have the same gap. Neither one cancels or
flushes data->set_multicast:

- ax88179_suspend() sets in_pm, turns off the clocks and writes
  AX_RX_CTL_STOP.
- ax88179a_suspend() enters PM mode via ax88179_set_pm_mode() and
  calls usbnet_suspend().

Suppose this worker runs while in_pm is set. __ax88179_write_cmd()
sees ax88179_in_pm() and goes through usbnet_write_cmd_nopm(). The
worker can then write AX_MULFLTARY and an AX_RX_CTL value with
AX_RX_CTL_START set in the middle of the suspend sequence. That could
happen after the clocks are disabled or after AX_RX_CTL_STOP was
written.

If the worker instead runs just after suspend completes, it issues
control transfers against a suspended interface. It also leaves RX
enabled in the hardware register.

The old ax88179_write_cmd_async() path submitted its URBs directly from
ax88179_set_multicast(), so no deferred work could outlive the caller
and run across a suspend.

Should both suspend paths cancel the work before touching the
hardware? If the work is cancelled there, does resume reprogram
AX_MULFLTARY and AX_RX_CTL from the saved state? Otherwise a pending
filter update would be lost.

[Severity: Low]
The worker reads the shared filter buffer in dev->data and data->rxctl
without holding rx_ctl_lock and without taking a snapshot. Can
ax88179_set_multicast() run on another CPU at the same moment and
memset() or rebuild m_filter while ax88179_write_cmd() is copying it?

The device could then briefly get a partly cleared filter, or a filter
and rxctl from two different updates. set_multicast always calls
schedule_work() after it unlocks, so a later run will write the final
values. The window is short.

Before this patch, the async helper copied the filter synchronously
inside set_multicast.

[ ... ]

> @@ -390,16 +405,15 @@ void ax88179_set_multicast(struct net_device *net)
>  			*(m_filter + (crc_bits >> 3)) |= (1 << (crc_bits & 7));
>  		}
>  
> -		ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> -					AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE,
> -					m_filter);
> -
>  		rxctl |= AX_RX_CTL_AM;
>  	}
>  
>  	WRITE_ONCE(data->rxctl, rxctl);
> -	ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
> -				2, 2, &data->rxctl);
> +
> +	spin_unlock(&data->rx_ctl_lock);
> +
> +	/* defer register writes to a sleepable context */
> +	schedule_work(&data->set_multicast);
>  }

[Severity: Medium]
With rx-mode programming now deferred to a work item, what stops it
from running after the interface has been stopped?

ax88179a_stop() writes 0 to AX_RX_CTL and powers down the PHY.
ax88179_stop() stops RX on the legacy chips. Neither calls
cancel_work_sync(&ax179_data->set_multicast).

An rx-mode update queued just before ndo_stop can therefore run
afterwards. It writes READ_ONCE(data->rxctl) back into AX_RX_CTL, and
that value still has AX_RX_CTL_START set:

  ax88179_set_multicast()
    schedule_work(&data->set_multicast)
  usbnet_stop()
    ax88179a_stop()
      AX_RX_CTL = 0, PHY powered down
  ax88179_deferred_multicast_write()
    AX_RX_CTL = data->rxctl   <- RX re-enabled on a stopped device

A related problem: ax88179a_stop() clears only the register and leaves
AX_RX_CTL_START set in ax179_data->rxctl. ax88179a_set_features() is
not gated on netif_running(). Toggling rx-fcs or rx-all with ethtool
-K on a down interface writes that copy, START included, to the
hardware.

Should the stop callbacks cancel the work item? Should the software
copy of rxctl drop AX_RX_CTL_START while the device is stopped? Or
should set_features and the worker skip the AX_RX_CTL write when the
interface is not running?

[Severity: Medium]
This changes rx-mode programming for every chip, including the legacy
AX88178A/AX88179, which get no new features. The two
ax88179_write_cmd_async() URBs become a deferred work item that does
synchronous ax88179_write_cmd() and ax88179_write_u16() writes.

AX_MULFLTARY was previously written only in the AX_RX_CTL_AM branch. It
is now written on every rx-mode change. ax88179_write_cmd_async() is left
with no callers.

The commit message only says:

    In order to update AX_RX_CTL via ax88179_data->rxctl,
    writes to rxctl are protected by rx_ctl_lock.

Could the commit message describe the switch to deferred synchronous
register writes and the new work-item lifecycle, or could that go in its
own patch? Should the now unused ax88179_write_cmd_async() also be
removed?

[ ... ]

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
> index 7192674690749..72be6fb7b817c 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c

[ ... ]

> @@ -780,6 +782,25 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
>  		if (ret < 0)
>  			return ret;
>  	}
> +
> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
> +		u16 rxctl;
> +
> +		spin_lock(&ax179_data->rx_ctl_lock);
> +		rxctl = READ_ONCE(ax179_data->rxctl);
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> +		else
> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
> +		spin_unlock(&ax179_data->rx_ctl_lock);
> +		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2,
> +					READ_ONCE(ax179_data->rxctl));

[Severity: Medium]
rx_ctl_lock only serializes updates to the software copy in
ax179_data->rxctl. The AX_RX_CTL register writes all happen after
spin_unlock(). The header comment, though, says the lock protects the
register:

	spinlock_t rx_ctl_lock;  /* protect AX_RX_CTL */

Can the register end up out of sync with the copy? For example:

  worker                                ax88179a_set_features()
  ax88179_deferred_multicast_write()
    READ_ONCE(data->rxctl) == A
                                        rxctl = B under rx_ctl_lock
                                        ax88179_write_u16(..., B)
    ax88179_write_u16(..., A)

The register now holds A and the copy holds B. If the stale bit is
DROPCRCERR, every received frame gets the FCS framing wrong until the
next RX_CTL write. ax88179a_reset() follows the same pattern and writes
its local rxctl after unlocking.

ax88179a_mac_link_up() is also involved. It writes AX_RX_CTL_STOP,
reconfigures the MAC path and bulk-in settings, and restores rxctl only
under medium_status_mutex:

	/* Stop RX/TX for link configuration */
	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
	...
	mutex_lock(&ax179_data->medium_status_mutex);
	...
	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
	mutex_unlock(&ax179_data->medium_status_mutex);

The new writers in set_features and in the worker don't take that mutex.
Could they write a value with AX_RX_CTL_START while RX is meant to be
stopped?

The old async set_multicast writes could already race with mac_link_up.
The set_features writer, and its ordering against the unlocked worker,
are new.

> +
> +		if (ret < 0)
> +			return ret;
> +	}
> +
>  	return 0;
>  }

[ ... ]

> @@ -1039,9 +1063,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>  	pkt_end = 0;
>  	while (pkt_cnt--) {
>  		u64 pkt_desc = get_unaligned_le64(pkt_desc_ptr);
> +		netdev_features_t features = dev->net->features;
>  		u32 pkt_len_plus_padd;
> +		u32 fcs_trailer = 0;
>  		u32 pkt_len;
>  
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			fcs_trailer = ETH_FCS_LEN;
> +
>  		pkt_len = FIELD_GET(AX179A_RX_PD_LEN, pkt_desc);
>  		pkt_len -= (ax179_data->ip_align ? 2 : 0);
>  		pkt_len_plus_padd = ((pkt_len + 7 + (ax179_data->ip_align ? 2 : 0)) & 0x7FFF8);
> @@ -1050,10 +1079,19 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>  		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
>  			goto err;
>  
> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
> +		     !(features & NETIF_F_RXALL)) ||
> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
> +		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
>  			skb_pull(skb, pkt_len_plus_padd);
>  
> +			if (pkt_desc & AX179A_RX_PD_DROP)
> +				dev->net->stats.rx_dropped++;
> +
> +			if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
> +				dev->net->stats.rx_crc_errors++;
> +				dev->net->stats.rx_errors++;
> +			}

[Severity: Medium]
These counters are only incremented in the discard branch. With
NETIF_F_RXALL enabled, frames without AX179A_RX_PD_RX_OK skip this block
and are delivered, so rx_crc_errors and rx_errors never count them. Is
that intended? The commit message says "Count dropped packets and those
with incorrect FCS".

Frames dropped only because pkt_len is out of range (RX_OK set, no DROP)
are not counted anywhere, although rx_errors should include length
errors.

Every !RX_OK frame is counted as a CRC error. A frame with both
AX179A_RX_PD_DROP and !RX_OK is counted in both rx_dropped and
rx_crc_errors. Should these be counted separately?

>  			/* Next RX Packet Descriptor */
>  			pkt_desc_ptr++;
>  			continue;
> @@ -1063,6 +1101,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>  		if (!ax_skb)
>  			goto err;
>  
> +		if (!(features & NETIF_F_RXFCS))
> +			pkt_len -= fcs_trailer;
> +

[Severity: Medium]
fcs_trailer, the length checks and this trim all come from
dev->net->features. They don't come from the AX_RX_CTL_DROPCRCERR
setting the MAC used when it formatted the frame. Can the two disagree?

ax88179a_set_features() writes the new DROPCRCERR value to hardware from
inside ndo_set_features. __netdev_update_features() only updates
dev->features after ndo_set_features returns, and nothing quiesces RX
first. In-flight bulk-in URBs and data buffered in the device were
formatted with the old setting.

When rx-all is toggled without rx-fcs, are frames mis-framed for a short
time?

On disable, the last 4 real bytes of each frame are cut off, and
minimum-size frames fail the "< 2 + ETH_HLEN + fcs_trailer" check. On
enable, the FCS goes up the stack as payload.

The mismatch can also become persistent. Address-list changes don't need
RTNL, so ax88179_set_multicast() can run concurrently. It recomputes
DROPCRCERR from the old net->features:

	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
		rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */

If that runs after set_features has written the new value, the hardware
stays in the old FCS mode while net->features reports the new one. This
lasts until the next rx-mode change.

Also, if the AX_RX_CTL write in ax88179a_set_features() fails, the copy
keeps the new DROPCRCERR but net->features stays old. A later
ax88179a_mac_link_up() then writes that copy to hardware.

>  		skb_put(ax_skb, pkt_len);
>  		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
>  		       pkt_len);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-fcs-v5-0-b84878a684f2%40birger-koblitz.de
