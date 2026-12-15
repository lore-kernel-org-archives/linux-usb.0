Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354696;
	b=wbKmzs2LOg5HCbOVXsea4LM0Q74NIgn8LODv1JFnw7zNqC5+NDhqtkaKWxaqjzRXVrib
	 H1DBZba5iRA5KJY/QiM6E1zDWI6+tIKX1Flw9pIRlwUQ4OVSLuH+CIjG0S3U87HgbCUc6
	 +bS/eaeTVXL6URB8ObFFBTL9hpY12rnTvskjrwqteWNPfZfGGZSb5Xj+jNZ7INE4GDnzJ
	 AtV6UtWIOk5v+k6WwPkv/gEB+ss98kvgfLfeubZ7lsUpBLbudirFRMAMgPV0Ov74tFYck
	 VbcOaGXZvktLs9JWJEh/vyvZ1TJl+H+JN5bd3kUobebmFC90alHUG4dhYB9bBhZUV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sfx48mnlSzA9juPZrHpfuNDlgGKvJlpaRIbPEZ2fURU=;
	b=N4oLqz9OSX77CTpR17M0qbjiMQwpnNHcNHyse+jAbnw5WxbxEfCuUX2UXs2JvEK29v9T
	 8w9fQoOHYUkASbCQEkqzpF/YfsEBbPTP4d5KzKaqkuVNiQPSBoUbnOt3Q0rv/MyxTAPXS
	 W2tdRrEqc7+6IxtR8ZmRAwX4bFNJ/YsqaZ2/BCmRnBSwSbod/+D1cdRfKPTZmHIdm40S8
	 nrNjwVyICOzr56WQ/u+k2hIFyw/3l9eOCyrPz+rTx1MFDGGWlSaeOMkKdD+n0G6XJPo9k
	 oUjzRNkyyh3d+oBSfOyTwG35ENXmt3+vb+fQ+znPJs4auaprRSCrCQ0XpKhcoyBMZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLryqP+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD566606A338
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLryqP+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8771F00936;
	Tue, 15 Dec 2026 17:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354696;
	bh=Sfx48mnlSzA9juPZrHpfuNDlgGKvJlpaRIbPEZ2fURU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OLryqP+KlqRNJli8whtpun8oE+HaMNkhq42pczXJWKnEGHT6D1DLrqnYG2ubq/8R1
	 usjcT8MvUTIA4ot0EZxjx8rUKFgj6n0KspT/qW9d+k3evY1uNEN/VRGtTVUvC6T4j3
	 MARv2Pq0aTdiS3uOdWFGkjhyrJeRVnF7NZ1O2ixglHLB0T8mjq4z2LN/zjy44TpIdt
	 7+JkVB0T8aJTm8jAWTpgEnGSrWbowtdm1A0T+HQSntGH44H9xnlSMx9wxhorKaEJTR
	 8VV+yLvg1AmYpms3NaCzGOvj4S5dKcY2hjPhHn3PYytGwZCz7HGceY/7C6JBKIETEz
	 YO31B6CMf3Muw==
Message-ID: <sashiko-outbox-271138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 3/3] net: usb: ax88179: Enable PTP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214-ptp-v3-3-6c4e3f343c31@birger-koblitz.de>
References: <20261214-ptp-v3-0-6c4e3f343c31@birger-koblitz.de>
 <20261214-ptp-v3-3-6c4e3f343c31@birger-koblitz.de>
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
Date: Tue, 15 Dec 2026 17:11:36 +0000

Thank you for your contribution! Sashiko AI review found 28 potential
issues to consider:
- [Critical] net: usb: ax88179: recursive tx_skbs.lock deadlock in
  ax88179a_tx_fixup()
- [Critical] net: usb: ax88179: spinlock self-deadlock in
  ax88179a_tx_fixup()
- [High] net: usb: ax88179: ax88179a_tx_fixup() writes jiffies to wrong
  skb->cb
- [High] net: usb: ax88179: SKB leak on skb_clone() failure in
  ax88179a_tx_fixup()
- [High] net: usb: ax88179: premature PTP work cancellation in
  ax88179a_suspend()
- [High] net: usb: ax88179: leaked tx_skbs and drained ptp_info_buf in
  TX TS matching
- [Medium] net: usb: ax88179: HWTSTAMP_FILTER_ALL advertised despite
  PTP-only HW
- [Medium] net: usb: ax88179: TX/RX fixup ignores tx_tstamp and
  rx_tstamp flags
- [Medium] net: usb: ax88179: SKBTX_IN_PROGRESS set after
  skb_tx_timestamp()
- [Medium] net: usb: ax88179: AX88279 PHC exposed uninitialized in
  ax88179a_bind()
- [Medium] net: usb: ax88179: ptp_config() on link up resets addend and
  gates clocks
- [Medium] net: usb: ax88179: AX_USB_EP4_EN left set when PTP_1588_CLOCK
  is disabled
- [Medium] net: usb: ax88179: unconditional PTP strips AX88179A SG and
  TSO offloads
- [Medium] net: usb: ax88179: AX88179A TX timestamp poll scheduled
  before URB submit
- [Medium] net: usb: ax88179: orphaned PTP SKB on skb_copy_expand()
  failure in tx_fixup
- [Medium] net: usb: ax88179: out-of-bounds metadata reads in
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: data race on ptp->ep4_buf in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: unlocked PHC clock RMW in
  ax88179a_ptp_adjtime()
- [Medium] net: usb: ax88179: unthrottled URB resubmit and log flood on
  AX88279 errors
- [Medium] net: usb: ax88179: missing ptp_config() before PHY
  power-cycle in resume
- [Medium] net: usb: ax88179: missing PTP work cancel and tx_skbs purge
  on stop
- [Medium] net: usb: ax88179: ax88179a_ptp_read_ts() detaches netdev on
  any error
- [Medium] net: usb: ax88179: short EP4 transfer stops TX timestamp URB
  resubmission
- [Medium] net: usb: ax88179: leak of ptp->ep4_buf in
  ax88179a_ptp_unregister()
- [Medium] net: usb: ax88179: leak of ptp->ep4_buf on usb_alloc_urb()
  failure
- [Low] net: usb: ax88179: redundant skb_clone() before
  skb_copy_expand() in tx_fixup
- [Low] net: usb: ax88179: unvalidated USB endpoint 4 in
  ax88279_ptp_read_ts()
- [Low] net: usb: ax88179: unmasked 48-bit seconds in RX and AX88279 PTP
  reads
--

commit 4ad5fdb7ee2c77b1ca1aad4bb637f3ea7d938dd7
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Enable PTP

This commit wires up PTP hardware timestamping for AX88179A-based USB
Ethernet devices during bind, unbind, suspend, resume, link state changes,
and in the TX and RX packet paths.  It also adds ethtool timestamping
capability reporting and hardware timestamping netdev ops.

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179=
a_devices.c
> index 69095110e7043..f73df9224b6f0 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c

[ ... ]

> @@ -145,6 +147,15 @@ static int ax88179a_suspend(struct usb_interface *in=
tf, pm_message_t message)
>  		rtnl_unlock();
>  	}
> =20
> +	if (netif_running(dev->net))
> +		ax88179a_ptp_kill_urbs(dev);
> +
> +	if (priv->ptp) {
> +		if (priv->chip_version =3D=3D AX_VERSION_AX88179A)
> +			cancel_work_sync(&priv->ptp->req_tx_timestamp);
> +		cancel_work_sync(&priv->ptp->process_ptp_info_buf);
> +	}
> +
>  	ret =3D usbnet_suspend(intf, message);

[Severity: High]
Can ax88179a_tx_fixup() re-schedule req_tx_timestamp after
cancel_work_sync() returns here?

EVENT_DEV_ASLEEP is only set and in-flight TX drained inside
usbnet_suspend(), so a concurrent transmit can still queue work before
suspend completes:

CPU0                              CPU1
ax88179a_suspend()
  cancel_work_sync(&req_tx_timestamp)
                                  ax88179a_tx_fixup()
                                    !test_bit(EVENT_DEV_ASLEEP, ...)
                                    schedule_work(&req_tx_timestamp)
  usbnet_suspend()
  ax88179_set_pm_mode(dev, false)
                                  ax88179a_ptp_read_ts_work()
                                    ax88179a_ptp_read_ts()
                                      ax88179_read_cmd()  <-- USB I/O while=
 suspended
                                      netif_device_detach()

Any negative USB error from that read permanently detaches dev->net.  In
addition, netif_running(dev->net) is checked outside rtnl_lock() before
ax88179a_ptp_kill_urbs(), and when WoL is enabled phylink_suspend() does
not flush pl->resolve, so an in-flight ax88179a_mac_link_up() can still
call ptp_read_ts().  Killing PTP URBs and cancelling both work items after
usbnet_suspend() avoids the TX race.

[ ... ]

> @@ -213,7 +224,8 @@ static int ax88179a_resume(struct usb_interface *intf)
>  		ax88179_write_cmd(dev, AX88179A_PHY_POWER, 0, 0, 1, &reg8);
>  		msleep(250);
>  	}
> -	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
> +	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A,
> +			  ax179_data->ptp ? AX_USB_EP4_EN : 0, 0, NULL);
> =20
>  	/* Now, that AX_FW_MODE_179A is enabled, the PHY needs a power-cycle.
>  	 * PHY-power is re-enabled in ax88179a_reset()

[Severity: Medium]
Does ax88179a_resume() need to call ptp_config() before cycling
AX88179A_PHY_POWER?

ax88179a_bind() notes that AX88179A requires a PHY power-cycle after
ptp_config() for PTP settings to take effect, but ax88179a_resume() cycles
the PHY without calling ptp_config() and ax88179a_mac_link_up() later runs
ptp_config() with no power-cycle.  Also, if the interface or link remains
down after resume, neither AX88179A nor AX88279 restores PTP clock
registers while /dev/ptpN stays registered.

[ ... ]

> @@ -353,6 +365,41 @@ static int ax88179a_set_eee(struct net_device *net, =
struct ethtool_keee *edata)
>  	return phylink_ethtool_set_eee(ax179_data->phylink, edata);
>  }
> =20
> +static int ax88179a_get_ts_info(struct net_device *net,
> +				struct kernel_ethtool_ts_info *info)
> +{
> +	struct ax88179_data *ax179_data =3D netdev2data(net);
> +
> +	if (!ax179_data->ptp)
> +		return ethtool_op_get_ts_info(net, info);
> +
> +	info->so_timestamping =3D SOF_TIMESTAMPING_TX_SOFTWARE |
> +				SOF_TIMESTAMPING_RX_SOFTWARE |
> +				SOF_TIMESTAMPING_SOFTWARE |
> +				SOF_TIMESTAMPING_TX_HARDWARE |
> +				SOF_TIMESTAMPING_RX_HARDWARE |
> +				SOF_TIMESTAMPING_RAW_HARDWARE;
> +
> +	info->phc_index =3D ax179_data->ptp->phc_index;
> +
> +	info->tx_types =3D BIT(HWTSTAMP_TX_OFF) |
> +			 BIT(HWTSTAMP_TX_ON);
> +
> +	info->rx_filters =3D BIT(HWTSTAMP_FILTER_NONE) |
> +			   BIT(HWTSTAMP_FILTER_ALL) |

[Severity: Medium]
Should HWTSTAMP_FILTER_ALL be advertised here when hardware only
timestamps PTP event frames?

ax88279_ptp_config() enables PTP-specific parser bits in AX_PTP_RX_CTRL0
and ax88179a_ptp_config() sets AX_PTP_RX_FILTER_GENERAL_MSG, so non-PTP
packets do not receive hardware RX timestamps.  Advertising and reporting
HWTSTAMP_FILTER_ALL misleads tools such as chronyd or tcpdump.  In
addition, ax88179a_hwtstamp_set() accepts any non-HWTSTAMP_FILTER_NONE
value without returning -ERANGE and overwrites it to HWTSTAMP_FILTER_ALL.

[ ... ]

> @@ -606,6 +669,11 @@ static void ax88179a_mac_link_up(struct phylink_conf=
ig *config,
> =20
>  	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1,
>  			 AX_MAC_RX_PATH_READY | AX_MAC_TX_PATH_READY);
> +
> +	if (ax179_data->ptp) {
> +		ax179_data->ptp->ptp_config(dev, speed);
> +		ax179_data->ptp->ptp_read_ts(dev);
> +	}
>  }

[Severity: Medium]
Does calling ptp_config() on every link-up discard PHC frequency tuning?

Both ax88179a_ptp_config() and ax88279_ptp_config() unconditionally reset
the timer addend register back to AX88179A_BASE_ADDEND, wiping out any
adjfine() adjustments across link flaps.  On AX88279, ax88279_ptp_config()
also writes 0 to AX_MAC_CLK_CTRL after AX_MAC_RX_PATH_READY and
AX_MAC_TX_PATH_READY are already enabled (momentarily gating off PTP and
XGMAC clocks while traffic paths are live), and its speed switch omits
SPEED_10, leaving AX_PTP_RX_CTRL0 and AX_PTP_TX_CTRL0 unconfigured or
stale on 10Mbps links.

[Severity: Medium]
On AX88179A, can ax88179a_mac_link_up() race with req_tx_timestamp work on
ptp->ep4_buf?

Both paths call ax88179a_ptp_read_ts(), which zeroes and fills the shared
ptp->ep4_buf without holding a lock before taking ptp_info_buf_lock to
parse it:

phylink resolve work              req_tx_timestamp work
ax88179a_mac_link_up()            ax88179a_ptp_read_ts_work()
  ax88179a_ptp_read_ts()            ax88179a_ptp_read_ts()
    ax88179_read_cmd(..., ep4_buf)
    spin_lock(&ptp_info_buf_lock)
    read ptp_info[i]                  memset(ep4_buf, 0, ...)  <-- data race

This can corrupt or drop TX timestamps.  Using a local buffer or
serializing entry into ax88179a_ptp_read_ts() with a mutex would avoid the
race.

[Severity: Medium]
On AX88279, can ax88279_read_ts_complete() trigger an unthrottled URB
resubmission storm and log flood on USB errors?

Because ax88179a_mac_link_up() submits the EP4 bulk-IN URB unconditionally
on link-up, any status other than -ECONNRESET, -ENOENT, or -ESHUTDOWN
(such as -EPIPE or -EPROTO during unplug or an EP4 halt) logs an
unratelimited netdev_info() and immediately resubmits ptp->urb from
completion context with no backoff or halt recovery, unlike
usbnet.c:rx_complete().

[Severity: Low]
Does ax88279_ptp_read_ts() submit a bulk-IN URB to hardcoded endpoint 4
without verifying the endpoint descriptor?

usbnet_get_endpoints() only discovers the first bulk-IN, bulk-OUT, and
interrupt endpoints.  On a non-conforming device lacking bulk-IN endpoint
4 or exposing it with a different transfer type, usb_submit_urb() fails
with -ENOENT or triggers the BOGUS urb xfer warning.

[Severity: Medium]
In ax88179a_ptp_read_ts(), should netif_device_detach(dev->net) be
restricted to -ENODEV?

Right now any negative return from ax88179_read_cmd() (such as a transient
-ETIMEDOUT or -EPIPE) permanently detaches the network interface with no
recovery path calling netif_device_attach(), whereas ax88279_ptp_read_ts()
only detaches on -ENODEV.

[Severity: Medium]
In ax88279_read_ts_complete(), does returning early on a short EP4
transfer permanently stop AX88279 TX timestamp reception?

When urb->actual_length < AX88279_PTP_EP4_SIZE, ax88279_read_ts_complete()
executes return instead of jumping to the out: label that calls
ptp->ptp_read_ts(dev) to resubmit ptp->urb, leaving the URB unsubmitted
until the link is bounced.

[ ... ]

> @@ -896,8 +966,10 @@ static int ax88179a_bind(struct usbnet *dev, struct =
usb_interface *intf)
> =20
>  	netif_set_tso_max_size(dev->net, 16384);
> =20
> -	/* Enable Transmission of Link Speed byte in interrupt URB */
> -	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
> +	/* Enable Transmission of Link Speed byte in interrupt URB
> +	 * and PTP functionality
> +	 */
> +	ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, AX_USB_EP4_EN, 0, N=
ULL);
>  	ax88179_write_cmd(dev, AX_RELOAD_EEPROM_EFUSE, 0, 0, 0, NULL);

[ ... ]

> @@ -927,6 +999,27 @@ static int ax88179a_bind(struct usbnet *dev, struct =
usb_interface *intf)
>  	 */
>  	pm_runtime_get_noresume(&intf->dev);
> =20
> +	ret =3D ax88179a_ptp_register(dev);
> +	if (ret < 0) {
> +		netdev_warn(dev->net, "Failed to register PHC device. (%d)\n", ret);
> +		netdev_warn(dev->net, "PTP disabled\n");
> +		/* Disable PTP functionality again and cycle PHY to take effect */
> +		ax88179_write_cmd(dev, AX_FW_MODE, AX_FW_MODE_179A, 0, 0, NULL);
> +		ax88179_write_u8(dev, AX88179A_PHY_POWER, 0, 0, 0);
> +		msleep(50);
> +		return 0;
> +	}
> +
> +	if (ax179_data->ptp && ax179_data->chip_version =3D=3D AX_VERSION_AX881=
79A) {
> +		ax179_data->ptp->ptp_config(dev, SPEED_UNKNOWN);
> +
> +		/* Power cycle PHY to make PTP settings take effect,
> +		 * reset() will power on the PHY again
> +		 */
> +		ax88179_write_u8(dev, AX88179A_PHY_POWER, 0, 0, 0);
> +		msleep(50);
> +	}
> +
>  	return 0;

[Severity: Medium]
When built with CONFIG_PTP_1588_CLOCK=3Dn, does ax88179a_bind() leave
AX_USB_EP4_EN enabled in firmware?

The CONFIG_PTP_1588_CLOCK=3Dn stub for ptp_clock_register() returns NULL, so
ax88179a_ptp_register() logs dev_err(), sets ret =3D PTR_ERR(NULL) (0),
clears ax179_data->ptp, and restores NETIF_F_SG | NETIF_F_TSO on AX88179A.
Because ret is 0, the rollback branch here is skipped, leaving firmware in
EP4/PTP mode while PTP is disabled and TSO/SG remain enabled.

[Severity: Medium]
As reported by Vadim Fedorenko on v1 [1], does unconditionally registering
PTP at bind time strip NETIF_F_SG and NETIF_F_TSO on AX88179A (and
AX88772D, which shares AX_VERSION_AX88179A) even when PTP is never used?

ax88179a_ptp_register() clears both flags from features, hw_features, and
vlan_features, so users cannot re-enable TSO or SG via ethtool -K and bulk
TCP traffic falls back to software GSO segmentation and SKB linearization.
This regression is also not mentioned in the commit message.

[Severity: Medium]
Once ax88179a_ptp_register() exposes /dev/ptpN, is ax88179a_ptp_adjtime()
serialized against concurrent clock_adjtime() or clock_settime() calls?

The POSIX clock layer only holds a shared read lock (get_posix_clock()),
so ax88179a_ptp_adjtime() performs an unlocked USB read-modify-write of
the 80-bit clock, allowing concurrent PHC updates to overwrite each other.

[Severity: Medium]
In ax88179a_ptp_register(), does a usb_alloc_urb() failure leak
ax88179a_ptp->ep4_buf?

Both the AX_VERSION_AX88279 and AX_VERSION_AX88179A cases jump to goto
err;, skipping the no_mem: label where kfree(ax88179a_ptp->ep4_buf) sits.

[Severity: Medium]
On AX88279, is /dev/ptpN exposed before its hardware clock is initialized?

ax88179a_bind() only calls ptp_config() for AX_VERSION_AX88179A, so on
AX88279 AX_PTP_CLK_EN, AX88279_PTP_LCK_CTRL0, and the timer addend and
period registers remain uninitialized until the first link-up, leaving any
earlier userspace PHC access operating on a stopped clock.

[ ... ]

> @@ -946,6 +1039,8 @@ static void ax88179a_unbind(struct usbnet *dev, stru=
ct usb_interface *intf)
> =20
>  	/* Configure RX control register =3D> stop operation */
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
> +	ax88179a_ptp_kill_urbs(dev);
> +	ax88179a_ptp_unregister(dev);

[Severity: Medium]
Does ax88179a_ptp_unregister() leak ax88179a_ptp->ep4_buf on every unbind?

ax88179a_ptp_register() allocates ep4_buf with kzalloc(), but
ax88179a_ptp_unregister() frees ax179_data->ptp without freeing ep4_buf.

[ ... ]

> @@ -1075,11 +1175,27 @@ static int ax88179a_rx_fixup(struct usbnet *dev, =
struct sk_buff *skb)
>  			__vlan_hwaccel_put_tag(ax_skb, htons(ETH_P_8021Q), vlan_tag);
>  		}
> =20
> +		if (pkt_desc & AX179A_RX_PD_PTP) {
> +			u64 ts_l, ts_h;
> +
> +			if (pkt_desc_ptr + 2 >=3D metadata_end) {
> +				dev_kfree_skb_any(ax_skb);
> +				goto err;
> +			}
> +			ts_l =3D get_unaligned_le64(++pkt_desc_ptr);
> +			ts_h =3D get_unaligned_le64(++pkt_desc_ptr);
> +
> +			ax88179a_process_rx_ts(ax_skb, ts_l, ts_h);
> +		}
> +
>  		usbnet_skb_return(dev, ax_skb);
>  		skb_pull(skb, pkt_len_plus_padd);
> =20
> +next_pkt:
>  		/* Next RX Packet Header */
>  		pkt_desc_ptr++;
> +		if (pkt_desc_ptr > metadata_end)
> +			goto err;
>  	}

[Severity: Medium]
Can these bounds checks against metadata_end allow out-of-bounds reads
into the trimmed rx_hdr trailer?

At next_pkt:, pkt_desc_ptr > metadata_end allows pkt_desc_ptr =3D=3D
metadata_end (or fewer than 8 bytes remaining) to enter the next
while (pkt_cnt--) iteration and read 8 bytes past metadata_end via
get_unaligned_le64(pkt_desc_ptr).  Similarly, pkt_desc_ptr + 2 >=3D
metadata_end checks the start of ts_h rather than its 8-byte end, allowing
a 1-to-7 byte over-read when the metadata length is not 8-byte aligned.
Checking (const u8 *)(pkt_desc_ptr + 1) > (const u8 *)metadata_end at loop
entry and (const u8 *)(pkt_desc_ptr + 3) > (const u8 *)metadata_end before
reading ts_l and ts_h fixes both.

[Severity: Low]
Does ax88179a_process_rx_ts() mask ts_h to the 16 upper bits of the 48-bit
seconds field?

timestamp_h <<=3D 32 shifts all 64 bits of ts_h without masking to 0xFFFF,
so any non-zero bits in bytes 10..11 of the RX PTP trailer overflow
timestamp_h * NSEC_PER_SEC and corrupt shhwtstamps->hwtstamp.  The same
unmasked 64-bit decode appears in ax88179a_ptp_gettime64() and
ax88179a_ptp_adjtime() when reading 12 bytes from AX88179A_PTP_GET_80B_LCK
on AX88279.

[ ... ]

> @@ -1123,6 +1240,38 @@ static struct sk_buff *ax88179a_tx_fixup(struct us=
bnet *dev, struct sk_buff *skb
>  	headroom =3D skb_headroom(skb);
>  	tailroom =3D skb_tailroom(skb);
> =20
> +	if (skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP && ax179_data->ptp) {
> +		struct sk_buff *ptp_skb;
> +
> +		ax88179a_ptp_age_out_skbs(ax179_data->ptp);
> +		if (skb_queue_len_lockless(&ax179_data->ptp->tx_skbs) > AX88179A_PTP_M=
AX_SKBS) {
> +			unsigned long flags;
> +
> +			spin_lock_irqsave(&ax179_data->ptp->tx_skbs.lock, flags);
> +			ptp_skb =3D skb_dequeue(&ax179_data->ptp->tx_skbs);
> +			if (ptp_skb)
> +				dev_kfree_skb_any(ptp_skb);
> +			spin_unlock_irqrestore(&ax179_data->ptp->tx_skbs.lock, flags);
> +		}

[Severity: Medium]
Should this check ax179_data->ptp->tx_tstamp, and should
ax88179a_rx_fixup() check ax179_data->ptp->rx_tstamp before calling
ax88179a_process_rx_ts()?

Neither flag written by ax88179a_hwtstamp_set() is read anywhere in the TX
or RX paths, so configuring HWTSTAMP_TX_OFF or HWTSTAMP_FILTER_NONE
(including the initial disabled state) has no effect.

[Severity: Critical]
Does calling skb_dequeue() while holding tx_skbs.lock cause an immediate
recursive spinlock self-deadlock?

skb_dequeue() acquires list->lock with spin_lock_irqsave() internally, so
entering this overflow branch locks up the CPU with interrupts disabled.
Calling __skb_dequeue() under the held lock (and freeing ptp_skb after
unlocking), or calling skb_dequeue() without the outer lock, avoids the
deadlock.

[Severity: Critical]
Because ax179_data->ptp->tx_tstamp is not checked above, can an
unprivileged local user trigger this tx_skbs.lock self-deadlock even when
HWTSTAMP_TX_OFF is configured?

sock_set_timestamping() permits any unprivileged socket to set
SOF_TIMESTAMPING_TX_HARDWARE, so sending more than AX88179A_PTP_MAX_SKBS
(256) packets enters the recursive spin_lock_irqsave() and skb_dequeue()
path and hangs the CPU.

> +		/* Keep the original SKB owned by the socket in our
> +		 * queue with PTP SKBs, while continuing TX with a
> +		 * clone, so that skb_tstamp_tx() can later return
> +		 * the TX timestamp via the socket's error channel.
> +		 */
> +		skb_shinfo(skb)->tx_flags |=3D SKBTX_IN_PROGRESS;
> +		ptp_skb =3D skb_clone(skb, GFP_ATOMIC);
> +		if (!ptp_skb)
> +			return NULL;
> +		skb_queue_tail(&ax179_data->ptp->tx_skbs, skb);
> +		skb =3D ptp_skb;
> +		*(unsigned long *)skb->cb =3D jiffies;
> +		// Get the TX timestamp
> +		if (!test_bit(EVENT_DEV_ASLEEP, &dev->flags) &&
> +		    ax179_data->chip_version =3D=3D AX_VERSION_AX88179A)
> +			schedule_work(&ax179_data->ptp->req_tx_timestamp);
> +	}
> +
>  	if (skb_cloned(skb) || !(headroom >=3D sizeof(tx_desc) && tailroom >=3D=
 padding_size)) {
>  		ax_skb =3D skb_copy_expand(skb, sizeof(tx_desc), padding_size, flags);
>  		dev_kfree_skb_any(skb);
>  		skb =3D ax_skb;
>  		if (!skb)
>  			return NULL;
>  	}

[Severity: Medium]
Is SKBTX_IN_PROGRESS set too late here to suppress fallback software TX
timestamps?

usbnet_start_xmit() calls skb_tx_timestamp(skb) before invoking
info->tx_fixup(), so __skb_tstamp_tx() sees SKBTX_IN_PROGRESS unset and
emits a duplicate software TX timestamp whenever a socket requests both
SOF_TIMESTAMPING_TX_HARDWARE and SOF_TIMESTAMPING_TX_SOFTWARE without
SOF_TIMESTAMPING_OPT_TX_SWHW.

[Severity: High]
Does returning NULL when skb_clone() fails leak the original socket-owned
skb?

Because ax88179a_info sets FLAG_MULTI_PACKET, usbnet_start_xmit()
overwrites its local skb with NULL and jumps to not_drop without freeing
the input SKB.  Calling dev_kfree_skb_any(skb) before returning NULL is
needed to avoid leaking the SKB and pinning its socket sk_wmem_alloc
accounting.

[Severity: High]
Once skb is queued onto ptp->tx_skbs, does ax88279_process_tx_ts() ever
unlink and free matched SKBs?

ax88279_process_tx_ts() ignores the return value of match_ptp_ts(), and
skb_tstamp_tx() clones orig_skb rather than consuming it, so matched SKBs
remain pinned at the head of tx_skbs holding socket sk_wmem_alloc charges.
On the next run, match_ptp_ts() checks the stale head SKB first and
unconditionally advances ptp_info_buf_tail on every mismatch, draining
ptp_info_buf and dropping all subsequent TX timestamps.

[Severity: High]
Is *(unsigned long *)skb->cb =3D jiffies writing to the wrong SKB?

Because it runs after skb =3D ptp_skb, it writes jiffies into the TX clone
(which skb_copy_expand() immediately frees) while the queued original SKB
retains stale cb bytes.  ax88179a_ptp_age_out_skbs() then either frees
freshly queued SKBs prematurely or breaks out at the head entry, blocking
age-out of the rest of the queue.  Storing jiffies in the original skb->cb
before skb_queue_tail() fixes this and avoids racing with readers of
tx_skbs.

[Severity: Medium]
On AX88179A, can scheduling req_tx_timestamp here miss the TX timestamp?

The worker can run ax88179a_ptp_read_ts() and issue its single
AX_PTP_TIMESTAMP_REQ control read before skb_copy_expand() completes and
usbnet_start_xmit() submits the bulk-OUT URB; when count =3D=3D 0,
ax88179a_ptp_read_ts() returns 0 with no retry or TX-completion trigger.

[Severity: Medium]
If skb_copy_expand() fails below, does the original SKB remain orphaned on
ptp->tx_skbs?

The packet is dropped without transmission, yet the original SKB stays
queued with SKBTX_IN_PROGRESS set (and req_tx_timestamp already scheduled
on AX88179A), holding socket write-buffer memory and causing
match_ptp_ts() to drain ptp_info_buf entries against an untransmitted
packet.

[Severity: Low]
Is the skb_clone() above redundant before skb_copy_expand()?

Because the original SKB remains alive in tx_skbs, skb_cloned(skb) is
always true on the next check, so ptp_skb is unconditionally copied by
skb_copy_expand() and immediately freed.  Calling skb_copy_expand() once
directly from the original SKB before queueing it avoids the wasted clone
allocation on every timestamped TX packet.

[ ... ]

> @@ -1261,6 +1411,9 @@ static int ax88179a_stop(struct usbnet *dev)
>  	struct ax88179_data *ax179_data =3D dev->driver_priv;
>  	u16 reg16 =3D 0;
> =20
> +	if (ax179_data->ptp && ax179_data->chip_version =3D=3D AX_VERSION_AX881=
79A)
> +		cancel_work_sync(&ax179_data->ptp->req_tx_timestamp);
> +
>  	phylink_stop(ax179_data->phylink);

[Severity: Medium]
Should ax88179a_stop() (and ax88179a_mac_link_down()) also cancel
ptp->process_ptp_info_buf, and should ax88179a_stop() purge ptp->tx_skbs
unconditionally?

Without cancelling process_ptp_info_buf, ax88279_process_tx_ts() can keep
running after ndo_stop() returns.  In addition, if the interface is
stopped while the link is already down, phylink_stop() does not call
ax88179a_mac_link_down(), leaving any queued socket-owned SKBs pinned in
ptp->tx_skbs until unbind or reopen.

[1] https://lore.kernel.org/r/fb25c3d9-a352-4afa-ac21-415554a6bffe@linux.dev

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-ptp-v3-0-6=
c4e3f343c31@birger-koblitz.de?part=3D3
