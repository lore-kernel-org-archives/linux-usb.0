Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598358;
	b=C71kSE2WM0bhFgQuNU5K2slJ6zcWCZEq1QD+fV9IiazbKTsgriqEYvDpMDr3a8JHr4bj
	 EAqL7rvc5PMqOiatwrRjoVzdU9IC+wlYiuF/fOJJmVBtDrLMPs/MOcdL/xUjEgKWXaWgh
	 CR4eRS2/NL4/9XLECIY/YNbwcb3RJCZfca65hrXzgpzPwNnLcWss+CjFS5jFopem1sty+
	 y42ezQcH0Loqtn25XA+8ZduYLaKVXqRRqQzrwa7z3XSUcj1VX6bEAUManQpp3aAXB5SpY
	 feWp16g8rayXvTplyyij9pOt9KFQZ53EclqYfmV3dSBwBPdzLaIvBmm0HOhCDSQsRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598358;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cxWxYUuRLEKhaVrnPscwziqfiC7atlfyTLzQXvtLHnw=;
	b=z1NgZIEq0dg5dSlxSBwm/z+y+TfX3J4N5C3cZaWrDlB/Gp+aUbtQesrtWPHh2yNaEnVE
	 k7IDkj+arXugsWN420qvb5E8MVuBwZa/GAN9T9nUuOMlIgv957YMq5h/7TZ61plPTHp4W
	 Kqh9LwG6fI4h1rL4DvshgAd9356zU38P4gtd0DRdyL43Y4ZevaAT3Bx3VErQLBJaki+Xr
	 qK5VNi/WjnIjBTWN+ZZlUirkHloXiwm8tXEEGJXRpay1J/1Hb9YAB4j7Ga0k+Xm5mzEbp
	 W3505CY/wQ0XqAYgIcvxq6uNYw4eQ9fM1DS5UMBgRA+XcB7RuXYN3kgM1qa4RdNjDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5ZODhHB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86E07606A6AE
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 12:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5ZODhHB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49A491F000DB;
	Fri, 18 Dec 2026 12:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598358;
	bh=cxWxYUuRLEKhaVrnPscwziqfiC7atlfyTLzQXvtLHnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5ZODhHBOWj90Ql/3aFGQPi3nFatxhDadhxUS7BelaSfufALciEY4e4JbMenF3DTh
	 ugV1KXitNZkaRJ3NLNFDIj0x3WZad5k76Bu+925DuckIrl5MyemmSrjxD0wwGCztxI
	 6fwQRnJ/fME8gO+xwrIqowOHLER2CA/jF09lsG0PR5PnAqJ4ox+KAlGitaRMkhjlA9
	 fQCSFCyqibrH6c+JF4/aru1PcfNWmanqtC49pHp2HX++0FqMGeLUBSkxf/MxKnfwX7
	 zQpbj4f3ylskJO4Bx5Ls9u1zQeFToRN9wd9hbNtqinyG1Gohu532GkzxeLprrCS2qd
	 p5HLQt3RM+9xQ==
Message-ID: <sashiko-outbox-277679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 2/2] net: usb: ax88179: Support
 NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217-fcs-v8-2-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-0-ff94e9fd3421@birger-koblitz.de>
 <20261217-fcs-v8-2-ff94e9fd3421@birger-koblitz.de>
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
Date: Fri, 18 Dec 2026 12:52:37 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] net: usb: ax88179: softirq deadlock on rx_ctl_lock using
  spin_lock()
- [High] net: usb: ax88179: runtime-PM deadlock in ax88179_suspend()
- [Medium] net: usb: ax88179: missing set_multicast cancel in
  ax88179a_suspend()
- [Medium] net: usb: ax88179: re-queued set_multicast re-enables
  AX_RX_CTL_START
- [Medium] net: usb: ax88179: ax88179a_mac_link_up() RX_CTL stop race
- [Medium] net: usb: ax88179: incomplete AX_RX_CTL locking across
  writers
- [Medium] net: usb: ax88179: ax88179a_set_features() leaves stale rxctl
  on error
- [Medium] net: usb: ax88179: live RXFCS/RXALL toggle races with
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: ax88179a_rx_checksum() trusts L2-errored
  RXALL frames
- [Low] net: usb: ax88179: RXALL needlessly sets DROPCRCERR and
  over-allocates ax_skb
- [Low] net: usb: ax88179: broken RX error and drop stats in
  ax88179a_rx_fixup()
- [Low] net: usb: ax88179: extraneous 2-byte min-length offset in
  ax88179a_rx_fixup()
--

commit e67e8e52340b42abb3df4e386d3d48c824a4eafe
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This commit enables NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A devices,
updates ax88179a_rx_fixup() to account for the trailing FCS and count
errored or dropped frames, and moves multicast register writes from
ax88179_write_cmd_async() to a workqueue protected by rx_ctl_lock and
reg_update_sync_mutex.

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178=
a.c
> index 88dce368eacfe..7393610924ab3 100644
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
deadlock against ax88179_deferred_multicast_write() during USB runtime
autosuspend?

ax88179_driver sets .supports_autosuspend =3D 1, and legacy ax88179_bind()
does not hold a pm_runtime_get_noresume() reference.  During interface
close, __dev_close_many() runs ndo_stop() (ax88179_stop()) before clearing
IFF_UP, so a concurrent dev_mc_add() can re-queue set_multicast right
before usbnet_stop() drops its autopm reference and triggers autosuspend:

CPU0                              CPU1
usb_runtime_suspend()
  udev -> RPM_SUSPENDING
  ax88179_suspend()
                                  ax88179_deferred_multicast_write()
                                    mutex_lock(&reg_update_sync_mutex)
                                    usb_autopm_get_interface()
                                      rpm_resume(udev)
                                        waits for RPM_SUSPENDING
    cancel_work_sync(&set_multicast)
      waits for CPU1  <-- deadlock

Both threads hang permanently in TASK_UNINTERRUPTIBLE while CPU1 holds
reg_update_sync_mutex.  Even without the explicit
usb_autopm_get_interface() call, ax88179_write_cmd() and
ax88179_write_u16() call usbnet_write_cmd() while in_pm is still false,
which also calls usb_autopm_get_interface().

[ ... ]

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 8b9fafb7139a4..dbaa6f4751ad6 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c

[ ... ]

> @@ -347,6 +329,29 @@ int ax88179_set_eeprom(struct net_device *net, struc=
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
> +
> +	mutex_lock(&data->reg_update_sync_mutex);
> +	if (usb_autopm_get_interface(dev->intf) < 0)
> +		goto out;
> +
> +	spin_lock(&data->rx_ctl_lock);
> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
> +	spin_unlock(&data->rx_ctl_lock);

[Severity: High]
Can acquiring rx_ctl_lock with plain spin_lock() here deadlock against
softirq callers of ax88179_set_multicast()?

ax88179_set_multicast() runs as .ndo_set_rx_mode in BH/softirq context
(for example from IPv6 MLD joins in NET_RX_SOFTIRQ) and takes
spin_lock_bh(&data->rx_ctl_lock).  Meanwhile, all three process-context
callers -- ax88179_deferred_multicast_write(), ax88179a_set_features(),
and ax88179a_reset() -- take rx_ctl_lock with plain spin_lock() while
softirqs are enabled:

ax88179_deferred_multicast_write()
  spin_lock(&data->rx_ctl_lock)
  <softirq>
    __dev_set_rx_mode()
      ax88179_set_multicast()
        spin_lock_bh(&data->rx_ctl_lock)  <-- spins forever

Using spin_lock_bh() and spin_unlock_bh() in the process-context callers
would prevent this self-deadlock and the corresponding lockdep splat.

> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxc=
tl));
> +
> +	usb_autopm_put_interface(dev->intf);
> +out:
> +	mutex_unlock(&data->reg_update_sync_mutex);
> +}

[Severity: Medium]
Can a re-queued set_multicast work item write AX_RX_CTL_START back to the
hardware after stop or suspend?

In __dev_close_many(), ndo_stop() runs before IFF_UP is cleared, and
__dev_set_rx_mode() only checks IFF_UP and netif_device_present() without
holding RTNL:

CPU0                              CPU1
__dev_close_many()
  ax88179a_stop()
    cancel_work_sync(&set_multicast)
                                  dev_mc_add()
                                    ax88179_set_multicast()
                                      schedule_work(&set_multicast)
    write AX_RX_CTL =3D 0
    power off PHY
                                  ax88179_deferred_multicast_write()
                                    write AX_RX_CTL (AX_RX_CTL_START)

The same race happens in ax88179_suspend() because usbnet_suspend() leaves
IFF_UP set and calls netif_device_attach().  Unlike ax88179a_set_features(),
ax88179_deferred_multicast_write() does not check netif_running(dev->net)
or suspend state before writing READ_ONCE(data->rxctl), so it re-enables
MAC reception on a stopped or suspended device.

[ ... ]

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179=
a_devices.c
> index 7192674690749..46a34acb932f7 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c
> @@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_conf=
ig *config,
>  	if (dev->net->mtu > 1500)
>  		mode |=3D AX_MEDIUM_JUMBO_EN;
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
> +	mutex_unlock(&ax179_data->medium_status_mutex);
> =20
> +	mutex_lock(&ax179_data->reg_update_sync_mutex);
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_dat=
a->rxctl));
> -	mutex_unlock(&ax179_data->medium_status_mutex);
> +	mutex_unlock(&ax179_data->reg_update_sync_mutex);

[Severity: Medium]
Can ax88179a_set_features() or ax88179_deferred_multicast_write()
re-enable RX while ax88179a_mac_link_up() is reconfiguring the link?

ax88179a_mac_link_up() writes AX_RX_CTL_STOP and clears AX88179A_MAC_PATH
at entry without holding reg_update_sync_mutex, then performs multiple
blocking USB writes before taking reg_update_sync_mutex only around the
final AX_RX_CTL restore.  A concurrent feature or multicast update can
acquire reg_update_sync_mutex in between and write AX_RX_CTL_START while
the MAC and bulk-in registers are only partially configured.

[ ... ]

> @@ -780,6 +784,29 @@ static int ax88179a_set_features(struct net_device *=
net, netdev_features_t featu
>  		if (ret < 0)
>  			return ret;
>  	}
> +
> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
> +		u16 rxctl;
> +
> +		mutex_lock(&ax179_data->reg_update_sync_mutex);
> +		spin_lock(&ax179_data->rx_ctl_lock);
> +		rxctl =3D READ_ONCE(ax179_data->rxctl);
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			rxctl |=3D AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
> +		else
> +			rxctl &=3D ~AX_RX_CTL_DROPCRCERR;

[Severity: Low]
Why does enabling NETIF_F_RXALL without NETIF_F_RXFCS set
AX_RX_CTL_DROPCRCERR here and in ax88179a_reset()?

The earlier patch in this series, commit "net: usb: ax88179: Make
AX_RX_CTL_DROPCRCERR setting chip dependent", states that on AX88179A and
AX88772D this bit only keeps the 4-byte FCS attached and does not control
dropping corrupt frames.  Setting it for NETIF_F_RXALL alone sends four
extra bytes per frame over USB only for ax88179a_rx_fixup() to strip them.

Also, in ax88179a_rx_fixup(), netdev_alloc_skb_ip_align() allocates
pkt_len bytes before subtracting fcs_trailer when NETIF_F_RXFCS is off,
over-allocating every ax_skb by ETH_FCS_LEN bytes.

> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
> +		spin_unlock(&ax179_data->rx_ctl_lock);
> +
> +		if (!netif_running(net))
> +			rxctl &=3D ~AX_RX_CTL_START;
> +		ret =3D ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
> +		mutex_unlock(&ax179_data->reg_update_sync_mutex);
> +
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Medium]
Does ax88179a_set_features() leave ax179_data->rxctl out of sync with
dev->net->features if ax88179_write_u16() fails?

ax179_data->rxctl is updated before the register write, and on error
(for example -ENOMEM in __usbnet_write_cmd() while the device is still
healthy) __netdev_update_features() leaves dev->features unchanged while
ax179_data->rxctl keeps the new AX_RX_CTL_DROPCRCERR bit.  The next
multicast update or link-up will then program the rejected setting into
hardware, causing ax88179a_rx_fixup() to truncate four payload bytes or
append four stray FCS bytes on every frame.

[ ... ]

> @@ -944,6 +978,8 @@ static void ax88179a_unbind(struct usbnet *dev, struc=
t usb_interface *intf)
>  {
>  	struct ax88179_data *ax179_data =3D dev->driver_priv;
> =20
> +	cancel_work_sync(&ax179_data->set_multicast);
> +
>  	/* Configure RX control register =3D> stop operation */
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);

[Severity: Medium]
Should ax88179a_suspend() also cancel or quiesce set_multicast?

ax88179a_bind() initializes set_multicast and holds
pm_runtime_get_noresume(), so the interface stays RPM_ACTIVE during system
suspend while usbnet_suspend() keeps dev->net attached.  Because
ax88179a_suspend() never cancels set_multicast or takes
reg_update_sync_mutex, ax88179_deferred_multicast_write() can run on
non-freezable system_percpu_wq during or after suspend, racing on
ax179_data->in_pm and issuing AX_MULFLTARY and AX_RX_CTL writes alongside
phylink_suspend(), WoL setup, or ax88179a_resume().

[ ... ]

> @@ -1039,9 +1075,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, s=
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
Can toggling NETIF_F_RXFCS or NETIF_F_RXALL on a running interface corrupt
in-flight frames in ax88179a_rx_fixup()?

__netdev_update_features() calls ax88179a_set_features() while
dev->features still holds the old value, and only writes dev->features
afterward.  ax88179a_set_features() switches AX_RX_CTL_DROPCRCERR live
without draining in-flight RX URBs, and ax88179a_rx_fixup() reads
dev->net->features unlocked to decide whether four FCS bytes are present.
When disabling NETIF_F_RXALL with NETIF_F_RXFCS off, hardware stops
attaching the FCS while rx_fixup() still subtracts ETH_FCS_LEN, truncating
four bytes of payload (and the opposite transition leaks four FCS bytes or
drops max-MTU frames).

[ ... ]

> @@ -1050,10 +1091,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, =
struct sk_buff *skb)
>  		if (pkt_end > hdr_off || (pkt_cnt =3D=3D 0 && pkt_end !=3D hdr_off))
>  			goto err;
> =20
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

[Severity: Low]
Does the 2-byte offset in pkt_len < 2 + ETH_HLEN + fcs_trailer drop valid
14-15 byte Ethernet runt frames even with NETIF_F_RXALL enabled?

Unlike ax88179_rx_fixup(), ax88179a_rx_fixup() already subtracted the
optional 2-byte ip_align padding from pkt_len above (and ip_align is 0 on
AX88179A), so this check requires 16 + fcs_trailer bytes instead of
ETH_HLEN + fcs_trailer.

>  			skb_pull(skb, pkt_len_plus_padd);
> =20
> +			if (pkt_desc & AX179A_RX_PD_DROP)
> +				dev->net->stats.rx_dropped++;

[Severity: Low]
Are RX error and drop statistics double-counted or missed here?

A descriptor with both !AX179A_RX_PD_RX_OK and AX179A_RX_PD_DROP set
increments rx_crc_errors, rx_errors, and rx_dropped for the same frame,
whereas a frame with AX179A_RX_PD_RX_OK set and AX179A_RX_PD_DROP clear
that fails the pkt_len bounds check is discarded without updating any
error or drop counter.

[ ... ]

> @@ -1063,6 +1114,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, st=
ruct sk_buff *skb)
>  		if (!ax_skb)
>  			goto err;
> =20
> +		if (!(features & NETIF_F_RXFCS))
> +			pkt_len -=3D fcs_trailer;
> +
>  		skb_put(ax_skb, pkt_len);
>  		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_=
PAD : 0),
>  		       pkt_len);

[Severity: Medium]
With NETIF_F_RXALL enabled, can ax88179a_rx_checksum() mark L2-errored
frames as CHECKSUM_UNNECESSARY?

Frames with AX179A_RX_PD_RX_OK clear or AX179A_RX_PD_DROP set now reach
ax88179a_rx_checksum() right below this block.  Because
ax88179a_rx_checksum() only checks AX179A_RX_PD_L3_ERR and
AX179A_RX_PD_L4_ERR before setting CHECKSUM_UNNECESSARY on TCP/UDP
packets, corrupted frames whose checksum check was aborted by the MAC can
bypass software L4 checksum verification.

[ ... ]

> @@ -1216,6 +1270,7 @@ static int ax88179a_reset(struct usbnet *dev)
>  	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
> =20
>  	/* Configure RX control register =3D> start operation */
> +	spin_lock(&ax179_data->rx_ctl_lock);
>  	rxctl =3D AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_=
AB;
>  	if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279)
>  		rxctl |=3D AX_RX_CTL_DROPCRCERR;
> @@ -1223,7 +1278,10 @@ static int ax88179a_reset(struct usbnet *dev)
>  		rxctl |=3D AX_RX_CTL_IPE;
>  	if (dev->net->flags & IFF_PROMISC)
>  		rxctl |=3D AX_RX_CTL_PRO;
> +	if (dev->net->features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +		rxctl |=3D AX_RX_CTL_DROPCRCERR;
>  	WRITE_ONCE(ax179_data->rxctl, rxctl);
> +	spin_unlock(&ax179_data->rx_ctl_lock);
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);

[Severity: Medium]
Are all AX_RX_CTL and ax179_data->rxctl writers serialized by
reg_update_sync_mutex and rx_ctl_lock?

ax88179a_reset() writes AX_RX_CTL without reg_update_sync_mutex after
releasing rx_ctl_lock, and ax88179a_resume() calls it before rtnl_lock(),
so a concurrent ax88179a_set_features() or multicast write can interleave
and leave hardware AX_RX_CTL_DROPCRCERR out of sync with
dev->net->features.

Several other paths also bypass the new locking: ax88179_link_reset()
reads ax179_data->rxctl without rx_ctl_lock or READ_ONCE() and writes
AX_RX_CTL without reg_update_sync_mutex; ax88179a_stop() clears AX_RX_CTL
without reg_update_sync_mutex; and ax88179_deferred_multicast_write()
snapshots m_filter under rx_ctl_lock but reads data->rxctl outside it
after the USB write, which can pair an old multicast table with a newer
rxctl.

[1] https://lore.kernel.org/r/willemb.12089b7e97c83@google.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-fcs-v8-0-f=
f94e9fd3421@birger-koblitz.de?part=3D2
