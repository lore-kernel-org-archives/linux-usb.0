Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747521;
	b=O8kUeZJoRHZDppsfTYeUpQrbCN69/Nnp3t2mMIKey17eQr1JeIzE1GKH8yEAL/4DnO4M
	 T+jXImEn09wVss4MQj7/8H/uc0EggDBXEIFWxuwRItLAtvDk/0F295T8AVh/IQG50EF/C
	 0iUwz+j3oYgn6BUxvD3mBoNwYs/oYTXnXD3pmdp4PTqVM5jV2+r+uhnpOSrFMWW8YhbzT
	 Fbf2nRCBK+bFq0VJfNsD/F9GjGXZeQ1uDg9WO6sWbYn3nUwoZHUWKr63i0rjdlwF/IHbK
	 1S9qeNYlASjR5NW4Ao9K1GJrHQLDZ+lAeg4BKnAphinRyGLwDhnWegGPNDRzU47YD+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747521;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pjbexX/zHRYfq3k4eHIlGLWf0aL+KYsxckWIggiDupA=;
	b=kkJVO6N6giavEZfEmg9+jJsg6P4kdx0IUmoXbZCnYY9ymvn3ibyFP711/fbzojjR1Lfi
	 9aRZ0QjF8Rw1OKr4o7Fyp1qJwdO8854MRKMVxCZUVeVzDBY5i00ibAv2M2BxfQGq9JT99
	 USdTL9LIXW/QQodfU6K3JhJLarmtiU+oIO1hz96jd1Was7EU5UCZ5SQO4KP90SfLftw3d
	 hcCw6PKCTBLxLusBBT4MQ0+J4VwG2n33rwm+42h0lyYkcUMf+us3XXLlwf7ZjFf8sEiLe
	 BfLLTKt7ZLzfqMOPOHj5mozJqnuyyVbG51nZHmBZZdSrQK85+4NhCFi8YQOADpV0OMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMtl7e95;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DD6606A337;
	Sun, 20 Dec 2026 06:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMtl7e95
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B252F1F000D9;
	Sun, 20 Dec 2026 06:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797747521;
	bh=pjbexX/zHRYfq3k4eHIlGLWf0aL+KYsxckWIggiDupA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XMtl7e95hEITOf2xyRB0/Umy3sBdD7DPtVJXJieD1OWY8MsSd/M2TpQeH9+jf6r0C
	 IloyeIzS+1pT0w3lajVcC7WxoMYyow6OA2Wtff+UEWsZMsxURYbRIma6b9u7UoC+rx
	 mXsQyRxAMLnJvl54s43CQDAhgfy+PzdO0PQ/i7Ab/0ZvwDvhpN1IzPfg/7+wCzpBFx
	 YRaSUfJyXzWOuziMi9u0aChSS35aTWDH8KVDhfQZJMynfsTfmupV5az08noW0fPNZU
	 jOC9Jr19bpS5E5IEdDQ4USP2oonLaR6XyLtbXSZolQgrCW0hpr0fIfoP+IEQKEo+qa
	 J3S4rG4+t4YOg==
Subject: Re: [PATCH net-next v7 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Sun, 20 Dec 2026 06:18:40 +0000
Message-ID: <179774752027.3147.6537346091486584436@kernel.org>
In-Reply-To: <20261216-fcs-v7-2-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-2-a6a4e379126a@birger-koblitz.de>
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

Thank you for your contribution! Sashiko AI review found 15 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 8 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Deadlock: the patch adds rtnl_lock() to ax88179a_mac_link_up().
- [High] net: usb: ax88179: spin_lock() on rx_ctl_lock deadlocks with
  softirq
- [Medium] ax88179_deferred_multicast_write()
  (drivers/net/usb/ax88179_lib.c:332-356) does `locked =…
- [Medium] The patch adds a private work_struct (set_multicast) plus
  rtnl_trylock() to get a sleepable context for multicast/RX_CTL writes.
- [Medium] ax88179a_suspend() (drivers/net/usb/ax88179a_devices.c:131)
  never cancels the new set_multicast work.
- [Medium] rx_ctl_lock protects only the ax179_data->rxctl shadow.
- [Medium] Possible deadlock on the legacy AX88179/178A between
  autosuspend and the new work.
- [Medium] The new RXFCS/RXALL support toggles AX_RX_CTL bit 0x0100,
  which the driver names AX_RX_CTL_DROPCRCERR (ax88179_lib.h:66;…
- [Medium] net: usb: ax88179: global rtnl_lock held across USB I/O and
  extra write
- [Medium] net: usb: ax88179: set_multicast re-arming re-enables
  AX_RX_CTL_START
- [Low] The commit message says only that 'writes to rxctl are protected
  by rx_ctl_lock'.
- [Low] The subject and message say NETIF_F_RXFCS/NETIF_F_RXALL are added
  'on AX88179A', but the gate in ax88179a_bind() is `chip_version ==…
- [Low] ax88179a_set_features() changes the hardware FCS-retention bit
  (AX_RX_CTL write at line 802) while dev->net->features still holds the…
- [Low] ax88179a_set_features() commits the new DROPCRCERR state into
  ax179_data->rxctl (WRITE_ONCE at line 797) before the AX_RX_CTL USB…
- [Low] ax88179a_mac_link_up() starts by writing AX_RX_CTL_STOP and
  clearing AX88179A_MAC_PATH ('Stop RX/TX for link configuration'), then…

--

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This commit adds NETIF_F_RXFCS and NETIF_F_RXALL for the AX88179A and
accounts for a trailing FCS in ax88179a_rx_fixup(). It adds rx_ctl_lock
to protect the rxctl shadow and converts ax88179_set_multicast() from
async USB writes to a deferred work item. It also counts CRC errors and
dropped packets.

> In order to update AX_RX_CTL via ax88179_data->rxctl,
> writes to rxctl are protected by rx_ctl_lock.

[Severity: Low]
Could the commit message describe the other locking changes in this patch?

It also adds rtnl_lock()/rtnl_unlock() inside the phylink mac_link_up
callback, and it moves the medium_status_mutex unlock in
ax88179a_mac_link_up() ahead of the AX_RX_CTL write.

The new worker uses rtnl_trylock() and continues even when the trylock
fails. The justification is a comment saying the function "can be called
from context where RTNL is already held", which cannot be true for a
work_struct callback.

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
> index 88dce368eacfe..010502bfd1217 100644
> --- a/drivers/net/usb/ax88179_178a.c
> +++ b/drivers/net/usb/ax88179_178a.c
> @@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, pm_message_t message)
>  	u16 tmp16;
>  	u8 tmp8;
>  
> +	cancel_work_sync(&priv->set_multicast);
>  	ax88179_set_pm_mode(dev, true);

[Severity: Medium]
Can this deadlock against the new work during runtime autosuspend?

ax88179_178a_driver sets .supports_autosuspend = 1, so ax88179_suspend()
is also the runtime suspend callback. The first blocking call in
ax88179_deferred_multicast_write() is:

	if (usb_autopm_get_interface(dev->intf) < 0)
		goto out;

The interface has no runtime PM callbacks of its own, so rpm_resume()
goes to the parent usb_device. When the parent is RPM_SUSPENDING,
rpm_resume() waits for that suspend to finish.

If the work is running when the usb_device runtime suspend reaches
ax88179_suspend():

  runtime suspend
    ax88179_suspend()
      cancel_work_sync(&priv->set_multicast)   waits for the work

  kworker
    ax88179_deferred_multicast_write()
      usb_autopm_get_interface()               waits for the suspend

For this, the work has to be in flight after usbnet_stop() drops the
autopm reference. That can happen if ndo_set_rx_mode queues the work again
after the cancel in ax88179_stop(), and the work then runs just as
autosuspend begins. Is that window reachable?

[ ... ]

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 8b9fafb7139a4..e259c1bb61bcc 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c

[ ... ]

> @@ -347,6 +329,32 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
>  	return ret;
>  }
>  
> +void ax88179_deferred_multicast_write(struct work_struct *param)
> +{
> +	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
> +	struct usbnet *dev = data->dev;
> +	u8 m_filter[AX_MCAST_FLTSIZE];
> +	int locked;
> +
> +	/* Function can be called from context where RTNL is already held */
> +	locked = rtnl_trylock();
> +	if (usb_autopm_get_interface(dev->intf) < 0)
> +		goto out;

[Severity: Medium]
Is this comment accurate? ax88179_deferred_multicast_write() runs as a
work_struct callback in a kworker, so the task running it never holds
RTNL itself.

rtnl_trylock() fails only when another task holds RTNL. Examples are
ax88179a_set_features(), ax88179a_mac_link_up(), or the ndo_stop path
waiting in cancel_work_sync().

When the trylock fails, the AX_MULFLTARY and AX_RX_CTL writes below still
go ahead, and locked is used only to decide whether to unlock. Doesn't
that skip serialization in exactly the case where another writer is
active?

A trylock is fine when the work reschedules itself on failure. Should it
do that here, or use a driver-private lock instead of RTNL?

> +
> +	spin_lock(&data->rx_ctl_lock);
> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
> +	spin_unlock(&data->rx_ctl_lock);
> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));

[Severity: High]
ax88179_set_multicast() takes rx_ctl_lock with spin_lock_bh(), which
suggests the lock is expected to be taken from BH context. The other
three users take it with plain spin_lock() while BH is enabled: this
worker, ax88179a_set_features() and ax88179a_reset().

ndo_set_rx_mode is not limited to process context. __dev_set_rx_mode()
runs under netif_addr_lock_bh(), and dev_mc_add() can be reached from
softirq, for example through igmp6_group_added().

Suppose such a softirq runs on a CPU where one of the process-context
holders already has rx_ctl_lock. ax88179_set_multicast() would then
spin on the lock forever. Lockdep would also report inconsistent
SOFTIRQ-ON-W and IN-SOFTIRQ-W usage once both paths have run.

Shouldn't all three process-context sites use spin_lock_bh() and
spin_unlock_bh() as well?

[Severity: Medium]
When rtnl_trylock() succeeds, the worker holds RTNL across
usb_autopm_get_interface() and two synchronous control transfers.
ax88179_write_cmd() and ax88179_write_u16() both end up in
usb_control_msg() with USB_CTRL_SET_TIMEOUT, so each write can block
for up to 5 seconds. ax88179a_mac_link_up() now does the same around
its AX_RX_CTL write.

RTNL is global. A slow or wedged adapter would stall rtnetlink,
ethtool, and netns setup and teardown for every interface on the
host, for up to 10 seconds per run of the worker. The work is queued
on every ndo_set_rx_mode call. An unprivileged user can trigger those
calls with IP_ADD_MEMBERSHIP or IPV6_ADD_MEMBERSHIP.

Before this patch, ax88179_set_multicast() submitted async URBs and
RTNL was not involved. The state being serialized is device-local.
Would a driver-private mutex be enough here?

The worker also writes AX_MULFLTARY on every run. The old code wrote
it only in the hash filter branch, where AX_RX_CTL_AM is set.
Promiscuous, allmulti and empty-list updates now get an extra
blocking control transfer. That transfer programs whatever filter
was last left in dev->data. Could the write be skipped when
AX_RX_CTL_AM is clear in the rxctl value being written?

[Severity: Medium]
rx_ctl_lock covers only the rxctl shadow. Every AX_RX_CTL register write,
here and in ax88179a_set_features(), ax88179a_reset() and
ax88179a_mac_link_up(), happens after the lock is dropped. Can the
register end up holding a stale value?

One possible ordering:

  kworker                          ethtool -K rx-fcs on (holds RTNL)
  rtnl_trylock() fails
  READ_ONCE(data->rxctl)  (old)
                                   ax88179a_set_features()
                                     shadow |= AX_RX_CTL_DROPCRCERR
                                     ax88179_write_u16(..., rxctl)
  ax88179_write_u16(..., old)

The chip then has AX_RX_CTL_DROPCRCERR clear, while the shadow and
dev->net->features say RXFCS is on. Wouldn't ax88179a_rx_fixup() then
mis-size every frame by 4 bytes until some later AX_RX_CTL write?

> +
> +	usb_autopm_put_interface(dev->intf);
> +out:
> +	if (locked)
> +		rtnl_unlock();
> +}

[ ... ]

> @@ -389,16 +397,15 @@ void ax88179_set_multicast(struct net_device *net)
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
> +	spin_unlock_bh(&data->rx_ctl_lock);
> +
> +	/* defer register writes to a sleepable context */
> +	schedule_work(&data->set_multicast);
>  }

[Severity: Medium]
The cancel_work_sync() calls in ax88179_stop(), ax88179a_stop() and
ax88179_suspend() don't prevent this work from being queued again.

__dev_close_many() clears __LINK_STATE_START before calling ndo_stop,
but it clears IFF_UP only after ndo_stop returns. __dev_set_rx_mode()
checks only IFF_UP and netif_device_present(). Callers such as
dev_mc_add() and dev_mc_del() hold netif_addr_lock_bh() but not RTNL.
So a multicast update that races with "ip link set down" can call
ax88179_set_multicast() right after the cancel and requeue the work.

Suspend has the same problem. usbnet_suspend() calls
netif_device_detach() and then netif_device_attach() again, and
IFF_UP stays set. The work can therefore be queued after
ax88179_suspend() has already set AX_CLK_SELECT to 0 and written
AX_RX_CTL_STOP.

The worker then writes data->rxctl to AX_RX_CTL unconditionally.
ax88179a_stop() clears the register but leaves AX_RX_CTL_START set in
the shadow. The legacy branch of ax88179_set_multicast() always sets
AX_RX_CTL_START. Wouldn't this restart RX on a stopped device with
the PHY powered off, or on a suspended one?

ax88179a_set_features() already masks AX_RX_CTL_START when
netif_running() is false. Should the worker do the same? Or should
ax88179_set_multicast() skip scheduling the work when the device is
not running or is suspended? ax88179a_stop() may also need to clear
AX_RX_CTL_START in the shadow.

[Severity: Medium]
Is a private work item needed here? include/linux/netdevice.h marks
ndo_set_rx_mode as deprecated in favor of ndo_set_rx_mode_async. That
callback runs in process context under rtnl_lock, with snapshots of the
address lists.

usbnet also provides usbnet_set_rx_mode(), which defers to
driver_info->set_rx_mode through the EVENT_SET_RX_MODE kevent, and
usbnet_stop() already cancels that kevent.

The commit message says the deferral is "in order to be able to lock the
update of rxctl". With the rtnl_trylock() fallthrough, RTNL is not
reliably held.

The private work also needs cancel_work_sync() in five places, and
ax88179a_suspend() is missing one. Could one of the existing mechanisms
be used instead?

[ ... ]

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
> index 7192674690749..504ea617b23d3 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c
> @@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
>  	if (dev->net->mtu > 1500)
>  		mode |= AX_MEDIUM_JUMBO_EN;
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
> +	mutex_unlock(&ax179_data->medium_status_mutex);
>  
> +	rtnl_lock();
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
> -	mutex_unlock(&ax179_data->medium_status_mutex);
> +	rtnl_unlock();

[Severity: High]
Can taking RTNL here deadlock? ax88179a_mac_link_up() is a phylink
mac_ops callback, and it is reached like this:

  phylink_resolve()   (pl->resolve work)
    mutex_lock(&pl->phydev_mutex)
    mutex_lock(&phy->lock)
    mutex_lock(&pl->state_mutex)
    phylink_link_up()
      ax88179a_mac_link_up()
        rtnl_lock()

Several paths in this driver hold RTNL while waiting on that work or on
those mutexes:

  ax88179a_stop()   (ndo_stop, RTNL held)
    phylink_stop()
      phy_stop()                          needs phydev->lock
      phylink_run_resolve_and_disable()
        flush_work(&pl->resolve)

  ax88179a_unbind()
    rtnl_lock()
    phylink_disconnect_phy()              takes pl->phydev_mutex
      flush_work(&pl->resolve)

  ax88179a_suspend()
    rtnl_lock()
    phylink_suspend()

Suppose a link-up resolution overlaps "ip link set down", a USB unplug
(usbnet_disconnect()->unregister_netdev()->ndo_stop) or a suspend.
Wouldn't both sides then wait forever with RTNL held?

Even without the race, the resolve work now takes pl->state_mutex and
phy->lock before RTNL, while phylink's ethtool and connect paths take
them under RTNL. Won't lockdep report a circular dependency on every
link-up?

Before this patch, this AX_RX_CTL write was done under
medium_status_mutex only.

[Severity: Low]
ax88179a_mac_link_up() begins with:

	/* Stop RX/TX for link configuration */
	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1, 0);

It then reprograms the pause, CDC, bulk-in and medium registers. Only
this final AX_RX_CTL write is under RTNL.

The new AX_RX_CTL write in ax88179a_set_features() and the one in
ax88179_deferred_multicast_write() can both set AX_RX_CTL_START. Can
either of them restart RX in the middle of this stop and reconfigure
window, while ax88179a_bulkin_config() and the CDC settings are only
partly programmed?

[ ... ]

> @@ -780,6 +784,27 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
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
> +			rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */

[Severity: Medium]
What does bit 0x0100 of AX_RX_CTL do on these chips? The driver calls it
AX_RX_CTL_DROPCRCERR, and aqc111.h has the matching
SFR_RX_CTL_DROPCRCERR. That name reads as "drop frames with CRC errors",
not "keep the FCS".

Other users of the macro don't fit the new comment either. The legacy
AX88179 always sets the bit, in ax88179_reset() and
ax88179_set_multicast(), and its rx_fixup never strips an FCS. The
AX88279 always sets it in ax88179a_reset(), but it never gets
RXFCS/RXALL, so fcs_trailer stays 0 for it in ax88179a_rx_fixup().

If the bit does mean "drop CRC errors", enabling rx-all would make the
hardware filter out the bad-FCS frames that RXALL is supposed to
deliver. With rx-all alone, ax88179a_rx_fixup() would also do:

		if (!(features & NETIF_F_RXFCS))
			pkt_len -= fcs_trailer;

on frames that carry no FCS, cutting off 4 bytes of real payload.

If the new comment is right instead, wouldn't the AX88279, and possibly
the legacy chip, already be passing up 4 FCS bytes as payload? Could the
bit's meaning be documented here?

> +		else
> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
> +		spin_unlock(&ax179_data->rx_ctl_lock);
> +
> +		if (!netif_running(net))
> +			rxctl &= ~AX_RX_CTL_START;
> +		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
> +
> +		if (ret < 0)
> +			return ret;

[Severity: Low]
If ax88179_write_u16() fails here, the new AX_RX_CTL_DROPCRCERR state is
already stored in ax179_data->rxctl and is not restored. The core keeps
the old dev->net->features when ndo_set_features fails.

ax88179_set_multicast() no longer clears AX_RX_CTL_DROPCRCERR. So a later
ax88179_deferred_multicast_write() or ax88179a_mac_link_up() would write
the uncommitted shadow value to the chip.

Wouldn't the MAC frame format and the fcs_trailer accounting in
ax88179a_rx_fixup() then disagree until the next ax88179a_reset()?
Should the shadow be updated only after the register write succeeds?

> +	}
> +
>  	return 0;
>  }

[ ... ]

> @@ -894,6 +922,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
>  	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
>  				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
>  
> +	if (ax179_data->chip_version == AX_VERSION_AX88179A)
> +		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;

[Severity: Low]
The subject says these features are for the AX88179A, but
ax88179_lib.h has:

	AX_VERSION_AX88179A		= 0x6,	/* Also AX88772D */

ax88179a_bind() tells the 772D apart only through is_ax88772d. Are
rx-fcs and rx-all meant to be advertised on AX88772D/E devices too? If
so, could the commit message say so?

[ ... ]

> @@ -944,6 +975,8 @@ static void ax88179a_unbind(struct usbnet *dev, struct usb_interface *intf)
>  {
>  	struct ax88179_data *ax179_data = dev->driver_priv;
>  
> +	cancel_work_sync(&ax179_data->set_multicast);
> +

[Severity: Medium]
The set_multicast work is cancelled here, in ax88179a_stop() and in the
legacy ax88179_suspend(). ax88179a_suspend() has no matching cancel:

	priv = dev->driver_priv;
	ax88179_set_pm_mode(dev, true);

	if (netif_running(dev->net)) {
		rtnl_lock();
		phylink_suspend(priv->phylink, !!priv->wolopts);

The work is queued on system_percpu_wq, which is not freezable.
ax88179a_bind() holds a runtime PM reference through
pm_runtime_get_noresume(), so usb_autopm_get_interface() in the work
still succeeds.

If the work was queued just before system suspend, can it write
AX_MULFLTARY and AX_RX_CTL in the middle of ax88179a_suspend(), or after
the device is suspended? That AX_RX_CTL value comes from data->rxctl,
which still has AX_RX_CTL_START set.

The work could also race with ax88179a_resume()->ax88179a_reset() while
it rewrites AX_RX_CTL.

[ ... ]

> @@ -1039,9 +1072,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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

[Severity: Low]
Here the trailer decision comes from dev->net->features. However,
ax88179a_set_features() changes AX_RX_CTL before
__netdev_update_features() updates dev->features. URBs already in flight
were also received under the old mode.

Around an ethtool -K rx-all or rx-fcs toggle, can frames lose 4 bytes of
payload, or be delivered with 4 trailer bytes counted as payload? The
stricter minimum length check would also drop some valid short frames
in that window.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-fcs-v7-0-a6a4e379126a%40birger-koblitz.de
