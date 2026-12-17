Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484589;
	b=PwxUAGzuX5WRjkh+kuofWSFHjyg2vVCxLpn31Kk4wsJYV6r6a54Rh7AoaB6rR7NgkoBt
	 zP9iyA1B7lTfGJgnHTlwgPuI51NxRZhgTwFtUWj3qWO0Uwj2R883Zut7GX0iyWN47YKEy
	 HlqmF7OtCKC85zVaeSPBhJIPFKPqwxW/xlYV6FxG/eP2Zs7vn7MsVFVbIxwuU6RrNZodI
	 SwpMlgCDIfHULYFRNN/2pl89yHEhEt+0098BtzpyJoxhFf8cGG1MxmYzTQhK3UJO4AhN0
	 ENO4IamQB3yy8+Px6kx8jo+77evaLqzvagv5fE4p/WwNngnnEp2Gk2d4XHHOw1LEh1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nCe6+VOzJH97VC57FRKP2iY2NWGPIaQ2uph6/ROEoJk=;
	b=mg7M30lBcq2VIviaUZ0XBMlgkupdwnOGe57UeK/wjVjYWbQ77CM2GTk7U0RNN/Sdb7vs
	 s7jhBUOJ1WoEjoqbzKQ/U21WGypDkMGC6LROM7NA1Qy5Czn1vR84doxabIZa4hyN7V0S8
	 Swl9n83vhqHt2cC/JxJ8zNj2xfMNLKYyGfTPwqvsYOZCkB1QC62ZqwEyFi86ECYruJpn5
	 CKUUFvuTnFfQ+cT/mpiIekGBmQZT/R1c2CsBTEP+AaPVmPVOHg4Izn4ZpjZFugBQOdrvs
	 4I4lS6a2mV9nafdT5IilsN0zi/FN5PwMNGfp3tWjoMk+UtYQsaKW+2MswUyQXKRL1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRCXY31z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EB3606A322
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 05:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRCXY31z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CF01F01564;
	Thu, 17 Dec 2026 05:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484589;
	bh=nCe6+VOzJH97VC57FRKP2iY2NWGPIaQ2uph6/ROEoJk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRCXY31z8DebYEinbgVUOZoZ14UIcUw8YmTfBQhtpyQyyfI2zJTV/3SkfiogcBfLX
	 iOH5m6jRPzCT9jhE+d1wrWlTH0rInfzzs34yx3baGz3UDd/LOYfEcPTJSVf5vwh4zQ
	 PJStIzJGLqMh4mGCLx1Ey08qxHg2fSEtfwW8CLMbfB+9eeJ++87fdaQQYenOF8Ythu
	 JP6hji1RstBhQaiVlgJ89228gMuRNa7wvuWbR9nM0MBtGXSia+gLYA60UXzw6Ssgsz
	 o6cjrlTZ2VFQlwrrr8YtDg4OZhyxbDNEh2RVJb0EklBm3VBmcfcSiEf/MhUHYK5Thc
	 ncPSHwKMJreNw==
Message-ID: <sashiko-outbox-274498@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: usb: ax88179: Support
 NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-fcs-v7-2-a6a4e379126a@birger-koblitz.de>
References: <20261216-fcs-v7-0-a6a4e379126a@birger-koblitz.de>
 <20261216-fcs-v7-2-a6a4e379126a@birger-koblitz.de>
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
Date: Thu, 17 Dec 2026 05:16:28 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] net: usb: ax88179: runtime-PM AB-BA deadlock in
  ax88179_suspend()
- [High] net: usb: ax88179: spin_lock() on rx_ctl_lock deadlocks with
  softirq
- [High] net: usb: ax88179a: rtnl_lock() in ax88179a_mac_link_up()
  deadlocks phylink
- [High] net: usb: ax88179: AB-BA deadlock from rtnl_lock() in
  ax88179a_mac_link_up()
- [High] net: usb: ax88179: runtime-PM deadlock in ax88179_suspend()
  cancel_work_sync()
- [Medium] net: usb: ax88179a: missing cancel_work_sync() in
  ax88179a_suspend()
- [Medium] net: usb: ax88179: rtnl_trylock() leaves AX_RX_CTL writes
  unserialized
- [Medium] net: usb: ax88179: global rtnl_lock held across USB I/O and
  extra write
- [Medium] net: usb: ax88179: set_multicast re-arming re-enables
  AX_RX_CTL_START
- [Medium] net: usb: ax88179: missing cancel_work_sync() in
  ax88179a_suspend()
- [Medium] net: usb: ax88179: ax88179a_set_features() leaks rxctl
  mutation on write error
- [Medium] net: usb: ax88179: live RXFCS/RXALL toggle races with
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: ax88179a_rx_checksum() trusts L2-errored
  RXALL frames
- [Low] net: usb: ax88179: broken RX error and drop stats in
  ax88179a_rx_fixup()
- [Low] net: usb: ax88179: RXALL sets DROPCRCERR and over-allocates
  ax_skb
--

commit bfae3a139affd497eee917c7acd8d7f0f653f70f
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This commit adds NETIF_F_RXFCS and NETIF_F_RXALL support for AX88179A
devices, protects the rxctl shadow with rx_ctl_lock, and moves multicast
register writes into a workqueue item.

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178=
a.c
> index 88dce368eacfe..010502bfd1217 100644
> --- a/drivers/net/usb/ax88179_178a.c
> +++ b/drivers/net/usb/ax88179_178a.c
> @@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, =
pm_message_t message)
>  	u16 tmp16;
>  	u8 tmp8;
> =20
> +	cancel_work_sync(&priv->set_multicast);
>  	ax88179_set_pm_mode(dev, true);
> =20
>  	usbnet_suspend(intf, message);

[Severity: High]
As reported by Willem de Bruijn on v6 [1], can this cancel_work_sync()
deadlock against ax88179_deferred_multicast_write() when USB autosuspend
is active?

ax88179_driver enables .supports_autosuspend and ax88179_bind() does not
hold pm_runtime_get_noresume(&intf->dev).  When runtime autosuspend enters
ax88179_suspend() while the work item is running:

CPU0                              CPU1 (kworker)
rpm_suspend(&udev->dev)
  /* status =3D RPM_SUSPENDING */
  ax88179_suspend()
    cancel_work_sync(...)         ax88179_deferred_multicast_write()
                                    locked =3D rtnl_trylock()
                                    usb_autopm_get_interface(dev->intf)
                                      rpm_resume(&udev->dev, 0)
                                        /* waits for RPM_SUSPENDING */
                                        <-- sleeps forever

If rtnl_trylock() succeeds before blocking, the deadlocked kworker also
holds rtnl_mutex indefinitely and stalls all network configuration
system-wide.

[ ... ]

> @@ -1111,8 +1117,10 @@ static int ax88179_net_reset(struct usbnet *dev)
> =20
>  static int ax88179_stop(struct usbnet *dev)
>  {
> +	struct ax88179_data *ax179_data =3D dev->driver_priv;
>  	u16 tmp16;
> =20
> +	cancel_work_sync(&ax179_data->set_multicast);
>  	ax88179_read_cmd(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE,

[Severity: High]
As reported by Willem de Bruijn on v6 [1], does cancelling set_multicast
here still leave a runtime-PM deadlock window on legacy AX88179/AX88178A
devices?

__dev_close_many() clears IFF_UP only after ndo_stop() returns, so a
concurrent dev_mc_add() can invoke ax88179_set_multicast() and re-queue
set_multicast right after this cancel_work_sync() and before usbnet_stop()
drops its autopm interface references.  Once those references reach zero,
runtime autosuspend can enter ax88179_suspend() and block in
cancel_work_sync() while ax88179_deferred_multicast_write() blocks in
usb_autopm_get_interface(dev->intf).

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 8b9fafb7139a4..e259c1bb61bcc 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c

[ ... ]

> @@ -347,6 +329,32 @@ int ax88179_set_eeprom(struct net_device *net, struc=
t ethtool_eeprom *eeprom, u8
>  	return ret;
>  }
> =20
> +void ax88179_deferred_multicast_write(struct work_struct *param)
> +{
> +	struct ax88179_data *data =3D container_of(param, struct ax88179_data, =
set_multicast);
> +	struct usbnet *dev =3D data->dev;
> +	u8 m_filter[AX_MCAST_FLTSIZE];
> +	int locked;
> +
> +	/* Function can be called from context where RTNL is already held */
> +	locked =3D rtnl_trylock();
> +	if (usb_autopm_get_interface(dev->intf) < 0)
> +		goto out;

[Severity: Medium]
Does rtnl_trylock() leave AX_RX_CTL and AX_MULFLTARY writes unserialized?

As a workqueue handler, this function never inherits RTNL from whoever
scheduled it.  When rtnl_trylock() returns 0 because another thread holds
RTNL (such as ax88179a_set_features()), the worker proceeds unlocked and
can overwrite hardware AX_RX_CTL with a stale AX_RX_CTL_DROPCRCERR bit,
desynchronizing hardware FCS framing from dev->net->features.

Reading data->rxctl outside rx_ctl_lock after the blocking AX_MULFLTARY
write can also pair a newer AX_RX_CTL_AM flag with an older filter table,
and neither ax88179a_mac_link_up() nor ax88179a_resume() serializes its
AX_RX_CTL writes against concurrent writers.  A dedicated driver-private
mutex (like medium_status_mutex) should serialize hardware AX_RX_CTL and
AX_MULFLTARY writes instead of using RTNL.

[Severity: Medium]
Should global rtnl_mutex be held across usb_autopm_get_interface() and
synchronous USB control transfers?

Each ax88179_write_cmd() blocks in usb_control_msg() with a 5000 ms
USB_CTRL_SET_TIMEOUT, so holding rtnl_mutex here (and in
ax88179a_mac_link_up()) stalls unrelated network control-plane operations
host-wide and can be triggered by unprivileged multicast joins via
setsockopt(IP_ADD_MEMBERSHIP).  Writing AX_MULFLTARY unconditionally even
when AX_RX_CTL_AM is clear also doubles synchronous EP0 I/O on
promiscuous, allmulti, and empty-multicast updates.

> +	spin_lock(&data->rx_ctl_lock);
> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
> +	spin_unlock(&data->rx_ctl_lock);

[Severity: High]
Can spin_lock(&data->rx_ctl_lock) deadlock with a softirq on the same CPU?

ax88179_set_multicast() runs under netif_addr_lock_bh() and is reachable
from softirq context (for example, igmp6_group_added() -> dev_mc_add()):

ax88179_deferred_multicast_write()
  spin_lock(&data->rx_ctl_lock)
  <softirq>
    ... -> dev_mc_add() -> __dev_set_rx_mode()
      ax88179_set_multicast()
        spin_lock_bh(&data->rx_ctl_lock)  <-- spins forever

ax88179a_set_features() and ax88179a_reset() also acquire rx_ctl_lock with
plain spin_lock(); all three process-context callers need spin_lock_bh()
and spin_unlock_bh().

> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxc=
tl));

[Severity: Medium]
Can this write re-enable AX_RX_CTL_START on a stopped or suspended device?

__dev_close_many() clears IFF_UP only after ndo_stop() returns, so a
concurrent dev_mc_add() can re-queue set_multicast after
cancel_work_sync() in ax88179_stop() or ax88179a_stop().  Similarly,
usbnet_suspend() re-attaches the netdev with IFF_UP set, and
ax88179a_mac_link_up() stops RX while reconfiguring link registers.
Because this worker writes data->rxctl (retaining AX_RX_CTL_START) without
checking netif_running(dev->net) or suspend/reconfiguration state, it can
turn RX back on after stop, suspend, or mid-link-up.

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179=
a_devices.c
> index 7192674690749..504ea617b23d3 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c
> @@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_conf=
ig *config,
>  	if (dev->net->mtu > 1500)
>  		mode |=3D AX_MEDIUM_JUMBO_EN;
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
> +	mutex_unlock(&ax179_data->medium_status_mutex);
> =20
> +	rtnl_lock();
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_dat=
a->rxctl));
> -	mutex_unlock(&ax179_data->medium_status_mutex);
> +	rtnl_unlock();

[Severity: High]
Can calling rtnl_lock() inside ax88179a_mac_link_up() deadlock with
phylink_stop() and phylink_suspend()?

phylink_stop() (called from ax88179a_stop() under RTNL) and
phylink_suspend() (called under RTNL from ax88179a_suspend()) both call
phylink_run_resolve_and_disable() -> flush_work(&pl->resolve):

CPU0                              CPU1
rtnl_lock()
ax88179a_stop()
  phylink_stop()
    flush_work(&pl->resolve)      phylink_resolve()
                                    phylink_link_up()
                                      ax88179a_mac_link_up()
                                        rtnl_lock()  <-- blocks forever

This permanently wedges rtnl_mutex system-wide.  AX_RX_CTL writes should
use a driver-private mutex instead of rtnl_lock().

[Severity: High]
Does taking rtnl_lock() here also invert lock ordering with phylink's
internal mutexes?

phylink_resolve() holds pl->phydev_mutex, phy->lock, and pl->state_mutex
across ax88179a_mac_link_up(), while phylink_stop(), phylink_suspend(),
and phylink_disconnect_phy() acquire phy->lock under rtnl_mutex:

CPU0                              CPU1
----                              ----
lock(rtnl_mutex)
                                  lock(&pl->phydev_mutex)
                                  lock(&phy->lock)
                                  lock(&pl->state_mutex)
lock(&phy->lock)
                                  lock(rtnl_mutex)

 *** DEADLOCK ***

CPU0: ax88179a_stop() -> phylink_stop() -> phy_stop()
CPU1: phylink_resolve() -> ax88179a_mac_link_up()

This triggers a lockdep circular-locking splat on link-up and deadlocks
interface close, suspend, or unbind.

[ ... ]

> @@ -780,6 +784,27 @@ static int ax88179a_set_features(struct net_device *=
net, netdev_features_t featu
>  		if (ret < 0)
>  			return ret;
>  	}
> +
> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
> +		u16 rxctl;
> +
> +		spin_lock(&ax179_data->rx_ctl_lock);
> +		rxctl =3D READ_ONCE(ax179_data->rxctl);
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			rxctl |=3D AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
> +		else
> +			rxctl &=3D ~AX_RX_CTL_DROPCRCERR;
> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
> +		spin_unlock(&ax179_data->rx_ctl_lock);
> +
> +		if (!netif_running(net))
> +			rxctl &=3D ~AX_RX_CTL_START;
> +		ret =3D ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
> +
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Low]
Should NETIF_F_RXALL set AX_RX_CTL_DROPCRCERR when NETIF_F_RXFCS is
disabled?

Commit "net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip
dependent" and the comment here state that AX_RX_CTL_DROPCRCERR only keeps
the 4-byte FCS attached and does not affect dropping corrupt frames.
Setting it for NETIF_F_RXALL alone (here and in ax88179a_reset())
transfers 4 unnecessary FCS bytes per frame over USB only to strip them in
ax88179a_rx_fixup(), which also allocates ax_skb before subtracting
fcs_trailer and over-allocates every frame by ETH_FCS_LEN.

[Severity: Medium]
Does this leave ax179_data->rxctl out of sync with dev->net->features if
ax88179_write_u16() fails?

ax179_data->rxctl is updated before the USB write and is not restored when
ret < 0 (for example, on -ENOMEM from kmemdup() in __usbnet_write_cmd()).
Because __netdev_update_features() keeps the old dev->features on error,
the next multicast update or link-up will write the rejected
AX_RX_CTL_DROPCRCERR bit to hardware, causing ax88179a_rx_fixup() to
truncate 4 payload bytes or pass 4 stray FCS bytes on every received
frame.

[ ... ]

> @@ -944,6 +975,8 @@ static void ax88179a_unbind(struct usbnet *dev, struc=
t usb_interface *intf)
>  {
>  	struct ax88179_data *ax179_data =3D dev->driver_priv;
> =20
> +	cancel_work_sync(&ax179_data->set_multicast);

[Severity: Medium]
Is ax88179a_suspend() missing a cancel_work_sync(&priv->set_multicast)
call?

Unlike ax88179_suspend(), ax88179a_suspend() never cancels set_multicast,
so ax88179_deferred_multicast_write() on system_percpu_wq can run during
suspend, after suspend (failing USB writes once can_submit is 0), or
mid-ax88179a_reset() on resume (re-enabling AX_RX_CTL_START).  When
rtnl_trylock() succeeds in the worker, it also inverts the USB PM -> RTNL
lock order used by ax88179a_suspend() and ax88179a_resume().

[Severity: Medium]
Does omitting cancel_work_sync() in ax88179a_suspend() also cause an
unprotected data race on ax179_data->in_pm?

ax88179a_suspend() toggles in_pm without locking around phylink_suspend(),
usbnet_suspend(), and WoL setup while a concurrent
ax88179_deferred_multicast_write() reads in_pm in __ax88179_write_cmd() to
pick between usbnet_write_cmd() and usbnet_write_cmd_nopm(), issuing
AX_MULFLTARY and AX_RX_CTL transfers concurrently with suspend.

[ ... ]

> @@ -1039,9 +1072,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, s=
truct sk_buff *skb)
>  	pkt_end =3D 0;
>  	while (pkt_cnt--) {
>  		u64 pkt_desc =3D get_unaligned_le64(pkt_desc_ptr);
> +		netdev_features_t features =3D dev->net->features;
>  		u32 pkt_len_plus_padd;
> +		u32 fcs_trailer =3D 0;
>  		u32 pkt_len;
> =20
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			fcs_trailer =3D ETH_FCS_LEN;

[Severity: Medium]
Can toggling NETIF_F_RXFCS or NETIF_F_RXALL under live traffic corrupt
received frames?

ax88179a_set_features() changes AX_RX_CTL_DROPCRCERR immediately without
draining in-flight 48 KiB RX URBs, and __netdev_update_features() only
commits dev->features after ndo_set_features() returns.  Because the RX
descriptor has no per-packet FCS-present flag, frames arriving across the
transition have mismatched framing, either truncating 4 bytes of payload
or leaking 4 FCS bytes (and dropping full-MTU frames).  dev->net->features
is also a 64-bit field read here without READ_ONCE().

> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_=
HLEN) {
> +		if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
> +			dev->net->stats.rx_crc_errors++;
> +			dev->net->stats.rx_errors++;
> +		}
> +
> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)=
) &&
> +		     !(features & NETIF_F_RXALL)) ||
> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
> +		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
>  			skb_pull(skb, pkt_len_plus_padd);
> =20
> +			if (pkt_desc & AX179A_RX_PD_DROP)
> +				dev->net->stats.rx_dropped++;

[Severity: Low]
Does this double-count frames with both !AX179A_RX_PD_RX_OK and
AX179A_RX_PD_DROP while leaving length-invalid drops uncounted?

A descriptor with both flags set increments rx_crc_errors, rx_errors, and
rx_dropped, violating the rtnl_link_stats64 contract that keeps rx_errors
separate from rx_dropped.  Conversely, a frame with AX179A_RX_PD_RX_OK set
and AX179A_RX_PD_DROP clear that fails the pkt_len bounds check is
discarded without incrementing rx_length_errors, rx_errors, or rx_dropped.

[Severity: Medium]
Can ax88179a_rx_checksum() mark L2-errored NETIF_F_RXALL frames as
CHECKSUM_UNNECESSARY?

When NETIF_F_RXALL is enabled alongside default-on NETIF_F_RXCSUM, frames
with AX179A_RX_PD_DROP set or AX179A_RX_PD_RX_OK clear now reach
ax88179a_rx_checksum(), which sets CHECKSUM_UNNECESSARY solely from the
absence of AX179A_RX_PD_L3_ERR and AX179A_RX_PD_L4_ERR.  If hardware skips
L3/L4 checksum verification on L2-errored frames, corrupt TCP or UDP
frames can bypass software checksum checks and be accepted by sockets.

[1] https://lore.kernel.org/r/willemb.12089b7e97c83@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fcs-v7-0-a=
6a4e379126a@birger-koblitz.de?part=3D2
