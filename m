Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625175;
	b=3DPG5WyCag//SPwOeRrkWCrEeyLSg1/JvhZ6qJ0YyzGhhdRbMc1XRUjv0xywR5zYECy0
	 19p7Sgi+bsBq7wGNH1t+LYs/rCq4fevXHgqtk09Bc07HQkYKPjQejECtmXsgMQNE8cTpu
	 qlW0YTW9OjiA/YfGC439+UQqhi7oo1RCC2guQ+sPR0mEybtSZT4QsLhx8iocSb/OyskAy
	 FfXmRo1c4Jo+zXPqrH023zleN2Jq182zQ8Ubc7G9kS2TeA5iaWAKoKI3kceVltMWLzfqX
	 l118ddA6OyVkobo7N3lOoLo8F+Lm+L71ggyXQNn+dVICAst4y9bC2xUBsZyzlJ9B6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RHz0LUQccmYaSUL6/I4XLeAyvNv9dVIhEe5mwT1aWq0=;
	b=UhinwVl71dXZA/p1i7pYaQm0OQs/0zlnlzWitCdFFM5T1V4hdMYOcTumdFQsaAI2uUpE
	 Ux8xX0W2gkcxdoTMvxllsV/lX0FFp282aEiX9n+Cqltfsr1mFeDnxRayvLcTUXysV+moM
	 HGrAq9BVMCmPZqAD8yIpH21fwGJd8OuSywP9rIFlYb+2qkXuluGA+0XqyKL4sofAc8v0I
	 b+oEMT3CuZuvJLkDxr3bBxa1WBI8Sa6vkqztwiu9vGwfpBh0buvJkirxLpv5+1N6NnWU1
	 LlVOzEmSDnK3yTkYg+kyQnUcQ9sVEhb15kA12NXNbrDOhRJhoOgFIyqGakRhVRrSorw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUMAUzSX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DE8606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 06:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gUMAUzSX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74C001F00936;
	Mon,  7 Dec 2026 06:32:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625174;
	bh=RHz0LUQccmYaSUL6/I4XLeAyvNv9dVIhEe5mwT1aWq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gUMAUzSXzE2JzWe+E+dM19kOwAq2Mzlfkh4WJMmUUXMJVpI10VBH+L3xuG2jrn7uD
	 7j+6udJK11LWVklK56S5i4MOj/1lI5XS0E4oiImCnFnOB/nLTEPQLlHUxUAYC58tVS
	 fv8e7BqlIUkuOVpa2YJ262vmBDkWYG5HmA7BYXq40rjI6ZHTzjy/gaPJi06eCUg5El
	 tLSdXZ9c7Op269fb/Sjf4bmV6E2cYVKRCMbWrJ2BKssnKLdxt+LRNTDnL2/86RG564
	 alhXaQ80hTLLtOfNOvuTfY8EplCzrASKJkpvm6S+6hC+6rlWuQEiRr/pCP1PgQ5JZS
	 kEcw9wc1hssdg==
Message-ID: <sashiko-outbox-253408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: usb: ax88179: Enable PTP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206-ptp-v2-3-2b0785e3c0e1@birger-koblitz.de>
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
 <20261206-ptp-v2-3-2b0785e3c0e1@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:32:54 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 32 potential
issues to consider:
- [Critical] net: usb: ax88179: UAF from unlocked tx_skbs walk in
  ax88279_process_tx_ts()
- [High] net: usb: ax88179: jiffies written to cloned skb->cb in
  ax88179a_tx_fixup()
- [High] net: usb: ax88179: skb leak on skb_clone() failure in
  ax88179a_tx_fixup()
- [High] net: usb: ax88179: premature PTP work cancellation in
  ax88179a_suspend()
- [High] net: usb: ax88179: active PTP URB double submission in
  ax88179a_resume()
- [High] net: usb: ax88179: mutex_lock() in atomic
  ax88279_read_ts_complete()
- [High] net: usb: ax88179: matched SKBs kept in tx_skbs drop later TX
  timestamps
- [High] net: usb: ax88179: unaligned embedded ep4_buf used for USB
  bulk-IN DMA
- [Medium] net: usb: ax88179: broken PTP registration under
  CONFIG_PTP_1588_CLOCK=3Dn
- [Medium] net: usb: ax88179: missing little-endian swap on 32-bit PPS
  writes
- [Medium] net: usb: ax88179: missing ptp_enable param disables AX88179A
  TSO/SG
- [Medium] net: usb: ax88179: get_ts_info() advertises unsupported
  one-step TX modes
- [Medium] net: usb: ax88179: TX/RX paths ignore hwtstamp
  tx_tstamp/rx_tstamp state
- [Medium] net: usb: ax88179: req_tx_timestamp work scheduled before TX
  URB submit
- [Medium] net: usb: ax88179: short read and detach bug in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: leak of ax_skb on PTP bounds error in
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: out-of-bounds metadata reads in
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: premature PTP URB submit in
  ax88179a_mac_link_up()
- [Medium] net: usb: ax88179: missing PTP work cancel and skb purge in
  ax88179a_stop()
- [Medium] net: usb: ax88179: orphaned PTP SKB on OOM in
  ax88179a_tx_fixup()
- [Medium] net: usb: ax88179: stop/link-down skips process_ptp_info_buf
  and tx_skbs
- [Medium] net: usb: ax88179: unsynchronized ep4_buf access in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: bad detach and short read in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: uninitialized ptp_ver in
  ax88179a_ptp_register()
- [Medium] net: usb: ax88179: SG/TSO not restored on fail in
  ax88179a_ptp_register()
- [Medium] net: usb: ax88179: missing LE swap on 32-bit PTP writes in
  ax88179a_ptp.c
- [Medium] net: usb: ax88179: endian-unsafe bitfields in PTP wire
  structs
- [Medium] net: usb: ax88179: unlocked PHC clock RMW in
  ax88179a_ptp_adjtime()
- [Medium] net: usb: ax88179: unsynchronized ep4_buf access in
  ax88179a_ptp_read_ts()
- [Medium] net: usb: ax88179: SKBTX_IN_PROGRESS set after
  skb_tx_timestamp()
- [Medium] net: usb: ax88179: TX timestamp poll scheduled before URB
  submission
- [Low] net: usb: ax88179: redundant skb_clone() before
  skb_copy_expand()
--

commit 1557014ddc294d9efd1d387c6131ebc60d87ef29
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Enable PTP

This commit wires PTP support into the AX88179A/AX88279 driver across
bind, unbind, suspend, resume, link state changes, ethtool timestamp
reporting, and the TX and RX packet paths.

> Adds a module parameter ptp_enable which allows to enable PTP
> support in the module. The default is not to enable PTP as PTP
> is not compatible with segmentation offload on the AX88179A.

[Severity: Medium]
Is this commit message description out of date?  There is no ptp_enable
module parameter in the driver; ax88179a_bind() unconditionally sets
AX_USB_EP4_EN and calls ax88179a_ptp_register(), which clears NETIF_F_SG
and NETIF_F_TSO from features, hw_features, and vlan_features on every
AX88179A device with EC version >=3D 3.  As a result, every AX88179A
adapter loses TSO and SG by default with no way to re-enable them via
ethtool -K.

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179=
a_devices.c
> index 69095110e7043..b8cd0a87d92e3 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c

[ ... ]

> @@ -137,6 +138,14 @@ static int ax88179a_suspend(struct usb_interface *in=
tf, pm_message_t message)
>  	int ret;
> =20
>  	priv =3D dev->driver_priv;
> +
> +	if (priv->ptp) {
> +		if (priv->chip_version =3D=3D AX_VERSION_AX88179A)
> +			cancel_work_sync(&priv->ptp->req_tx_timestamp);
> +		cancel_work_sync(&priv->ptp->process_ptp_info_buf);
> +		ax88179a_ptp_kill_urbs(dev);
> +	}
> +
>  	ax88179_set_pm_mode(dev, true);
> =20
>  	if (netif_running(dev->net)) {
> @@ -145,6 +154,9 @@ static int ax88179a_suspend(struct usb_interface *int=
f, pm_message_t message)
>  		rtnl_unlock();
>  	}
> =20
> +	if (netif_running(dev->net))
> +		ax88179a_ptp_kill_urbs(dev);
> +
>  	ret =3D usbnet_suspend(intf, message);

[Severity: High]
Can req_tx_timestamp and process_ptp_info_buf be re-scheduled after
cancel_work_sync() returns here?

Both work items are cancelled before ax88179a_ptp_kill_urbs(),
phylink_suspend(), and usbnet_suspend().  On AX88179A, TX stays active
and usbnet_start_xmit() invokes tx_fixup() before checking
EVENT_DEV_ASLEEP, so a timestamped TX can re-schedule req_tx_timestamp
during or after suspend:

CPU0                              CPU1
ax88179a_suspend()
  cancel_work_sync(req_tx_timestamp)
  cancel_work_sync(process_ptp_info_buf)
  ...
  usbnet_suspend()
                                  usbnet_start_xmit()
                                    ax88179a_tx_fixup()
                                      schedule_work(req_tx_timestamp)
                                  ax88179a_ptp_read_ts_work()
                                    ax88179_read_cmd(...) <-- suspended
                                    netif_device_detach()

On AX88279, an in-flight ptp->urb completion before the second
ax88179a_ptp_kill_urbs() can likewise re-schedule process_ptp_info_buf.
Both work items should be cancelled after phylink_suspend() and
ax88179a_ptp_kill_urbs(), with TX gated from scheduling req_tx_timestamp
while suspended.

[ ... ]

> @@ -232,6 +245,11 @@ static int ax88179a_resume(struct usb_interface *int=
f)
> =20
>  	ax88179_set_pm_mode(dev, false);
> =20
> +	if (netif_running(dev->net) &&
> +	    ax179_data->chip_version =3D=3D AX_VERSION_AX88279 && ax179_data->p=
tp) {
> +		ax179_data->ptp->ptp_read_ts(dev);
> +	}
> +
>  	return usbnet_resume(intf);
>  }

[Severity: High]
Can this double-submit the single shared ptp->urb on AX88279 resume?

Just above, phylink_resume() starts phylink and brings the link up via
ax88179a_mac_link_up(), which also calls ptp_read_ts(dev).  Because
ax88279_ptp_read_ts() unconditionally zeroes ptp->ep4_buf and calls
usb_fill_bulk_urb() and usb_submit_urb() on the single ptp->urb, the two
paths collide:

CPU0 (resume)                     CPU1 (phylink resolve)
phylink_resume()
                                  ax88179a_mac_link_up()
                                    ax88279_ptp_read_ts()
                                      usb_submit_urb(ptp->urb)
ax88279_ptp_read_ts()
  memset(ptp->ep4_buf, 0, ...)    <-- overwrites live DMA buffer
  usb_fill_bulk_urb(ptp->urb, ...)
  usb_submit_urb(ptp->urb)        <-- WARN_ONCE / -EBUSY

This call also runs outside rtnl_lock() (racing with ndo_stop()), runs
even on the err_out path, and leaves ptp->urb active if the link stays
down until ax88179a_stop(), which never calls ax88179a_ptp_kill_urbs().

[ ... ]

> +	info->tx_types =3D BIT(HWTSTAMP_TX_OFF) |
> +			 BIT(HWTSTAMP_TX_ON) |
> +			 BIT(HWTSTAMP_TX_ONESTEP_SYNC) |
> +			 BIT(HWTSTAMP_TX_ONESTEP_P2P);

[Severity: Medium]
Should HWTSTAMP_TX_ONESTEP_SYNC and HWTSTAMP_TX_ONESTEP_P2P be removed
here?  ax88179a_hwtstamp_set() only accepts HWTSTAMP_TX_OFF and
HWTSTAMP_TX_ON and returns -ERANGE for both one-step modes, so
advertising them misleads userspace PTP daemons.

[ ... ]

> @@ -496,7 +551,19 @@ static void ax88179a_mac_config(struct phylink_confi=
g *config, unsigned int mode
>  static void ax88179a_mac_link_down(struct phylink_config *config,
>  				   unsigned int mode, phy_interface_t interface)
>  {
> -	/* Nothing to do */
> +	struct usbnet *dev =3D netdev_priv(to_net_dev(config->dev));
> +	struct ax88179_data *ax179_data =3D dev->driver_priv;
> +
> +	if (ax179_data->ptp) {
> +		if (ax179_data->chip_version =3D=3D AX_VERSION_AX88279) {
> +			if (ax179_data->ptp->urb)
> +				usb_kill_urb(ax179_data->ptp->urb);
> +		}
> +		if (ax179_data->ptp && ax179_data->chip_version =3D=3D AX_VERSION_AX88=
179A)
> +			cancel_work_sync(&ax179_data->ptp->req_tx_timestamp);
> +
> +		ax179_data->ptp->pps_ctrl(dev, false);
> +	}
>  }

[Severity: Medium]
Should ax88179a_mac_link_down() (and ax88179a_stop()) also cancel
process_ptp_info_buf and purge ptp->tx_skbs?  Without cancelling
process_ptp_info_buf, ax88279_process_tx_ts() can keep running after
link-down or ndo_stop(), and queued socket SKBs remain pinned in
ptp->tx_skbs holding sk_wmem_alloc until USB unbind.

>  static void ax88179a_mac_link_up(struct phylink_config *config,
> @@ -511,6 +578,9 @@ static void ax88179a_mac_link_up(struct phylink_confi=
g *config,
>  	u8 bulk_config_speed =3D 0;
>  	u16 mode;
> =20
> +	if (ax179_data->ptp)
> +		ax179_data->ptp->pps_ctrl(dev, true);

[Severity: Medium]
Does pps_ctrl() corrupt the 32-bit PPS control register on big-endian
hosts?  Both ax88179a_ptp_pps_ctrl() and ax88279_ptp_pps_ctrl() read the
register into CPU byte order via ax88179_read_cmd(..., 4, &reg32), toggle
a bit, and write it back via ax88179_write_cmd(..., 4, &reg32).
ax88179_write_cmd() only byte-swaps 2-byte writes and sends 4-byte writes
in host byte order, so ax88179_write_u32() should be used instead.

[ ... ]

> @@ -606,6 +676,11 @@ static void ax88179a_mac_link_up(struct phylink_conf=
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
Does ax88179a_ptp_config() also miss little-endian conversion on 32-bit
writes on big-endian hosts?  It writes the host-endian u32 new_addend_val
with ax88179_write_cmd(..., AX_SET_ADDEND_SIZE, &new_addend_val) instead
of ax88179_write_u32(), which leaves 4-byte transfers unswapped (the same
issue affects ax88179a_ptp_pps_ctrl() and ax88279_ptp_pps_ctrl()).

[Severity: Medium]
Can calling ptp_read_ts() inside ax88179a_mac_link_up() permanently stop
AX88279 TX timestamp reception?  phylink_link_up() calls
netif_carrier_on() only after mac_link_up() and any sleeping
phylink_activate_lpi() call, whereas ax88279_read_ts_complete() returns
early without resubmitting ptp->urb if !netif_carrier_ok(dev->net).

[Severity: High]
Does activating ax88279_ptp_read_ts() here trigger sleeping-in-atomic
bugs and a potential deadlock in ax88279_read_ts_complete()?

ax88279_ptp_read_ts() registers ax88279_read_ts_complete() as an
asynchronous USB bulk-IN URB completion callback, which runs in atomic
context, and ax88279_read_ts_complete() calls
mutex_lock(&ptp->ptp_info_buf_mutex).  That triggers scheduling-while-
atomic warnings on every completion and deadlocks if the URB completes on
the same CPU while match_ptp_ts() holds ptp_info_buf_mutex.  Replacing
ptp_info_buf_mutex with a spinlock_t using spin_lock_irqsave() would
avoid this.

[Severity: High]
Is ptp->ep4_buf safe to pass directly to usb_fill_bulk_urb() for DMA?

In struct ax88179a_ptp, ep4_buf is embedded directly between ctrlreq and
ptp_info_buf without a separate kmalloc() allocation or DMA cacheline
alignment.  On non-cache-coherent architectures, streaming DMA cache
maintenance for ep4_buf can corrupt neighboring CPU-modified fields in
struct ax88179a_ptp or the received timestamp data.

[Severity: Medium]
Are struct ptp_info_279 and struct ptp_info_179a endian-safe on
big-endian hosts?  Both packed USB wire structures overlaid onto ep4_buf
use unguarded C bitfields (u8 reserved:3, status:1, msg_type:4), which
reverses the bit order on big-endian CPUs and breaks TX timestamp
parsing.  Using a plain u8 flags field with explicit masks or FIELD_GET()
avoids this.

[Severity: Medium]
Should ax88179a_ptp_read_ts() avoid detaching the netdev on transient USB
errors and handle short reads?  Unlike ax88279_ptp_read_ts(), which only
detaches on -ENODEV, ax88179a_ptp_read_ts() calls netif_device_detach()
on any negative return from ax88179_read_cmd() (such as -ETIMEDOUT),
permanently killing the interface until replug.  It also neither zeroes
ep4_buf nor checks ret against the expected transfer size, so a short
control read re-parses stale timestamps from previous transfers.

[Severity: Medium]
Can concurrent calls to ax88179a_ptp_read_ts() race on ptp->ep4_buf on
AX88179A?  ax88179a_mac_link_up() (phylink resolve work) and
ax88179a_ptp_read_ts_work() (req_tx_timestamp work) can both invoke
ax88179a_ptp_read_ts() at the same time:

CPU0 (phylink resolve)            CPU1 (req_tx_timestamp)
ax88179a_ptp_read_ts()            ax88179a_ptp_read_ts()
  ax88179_read_cmd(..., ep4_buf)
  mutex_lock(&ptp_info_buf_mutex)
  parse ptp->ep4_buf                ax88179_read_cmd(..., ep4_buf)
                                      <-- overwrites ep4_buf during parse

Because ax88179_read_cmd() fills ptp->ep4_buf before acquiring
ptp_info_buf_mutex, the second caller can overwrite ep4_buf while the
first is parsing it.

[ ... ]

> @@ -927,6 +1006,27 @@ static int ax88179a_bind(struct usbnet *dev, struct=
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

[Severity: Medium]
Does ax88179a_ptp_register() mishandle CONFIG_PTP_1588_CLOCK=3Dn?
USB_NET_AX88179 depends on PTP_1588_CLOCK_OPTIONAL, so the driver can be
built with CONFIG_PTP_1588_CLOCK=3Dn, where the ptp_clock_register() stub
returns NULL rather than an ERR_PTR.  Because ax88179a_ptp_register()
only checks IS_ERR(ax88179a_ptp->ptp_clock), it treats NULL as success
and leaves ax179_data->ptp active with phc_index =3D -1, disabling SG/TSO
on AX88179A and advertising broken hardware timestamping via ethtool.

[Severity: Medium]
Are NETIF_F_SG and NETIF_F_TSO permanently lost on AX88179A if
ptp_clock_register() fails?  ax88179a_ptp_register() clears both flags
from features, hw_features, and vlan_features before calling
ptp_clock_register() and does not restore them on its error path.  Since
ax88179a_bind() treats a negative return as non-fatal and continues with
PTP disabled, moving the feature clearing to after ptp_clock_register()
succeeds would avoid this.

[Severity: Medium]
Can ax88179a_ptp_register() read an uninitialized stack variable on a
0-byte USB control transfer?  u8 ptp_ver is left uninitialized and the
ax88179_read_cmd() return value is only checked for < 0; if
usb_control_msg() returns 0, __usbnet_read_cmd() does not write to
ptp_ver, so the subsequent ptp_ver < 3 check and log message use an
uninitialized stack byte.

[Severity: Medium]
Is ax88179a_ptp_adjtime() safe against concurrent PHC clock updates?
The POSIX clock layer only holds down_read(&clk->rwsem) across
adjtime() and settime64(), so two concurrent callers can interleave the
USB 80-bit clock read and write in ax88179a_ptp_adjtime() and silently
lose an adjustment.  Serializing the PHC clock operations with a mutex
would prevent this.

[ ... ]

> @@ -980,6 +1082,7 @@ static int ax88179a_rx_fixup(struct usbnet *dev, str=
uct sk_buff *skb)
>  	struct sk_buff *ax_skb;
>  	u32 hdr_off, pkt_end;
>  	__le64 *pkt_desc_ptr;
> +	u64 *metadata_end;

[ ... ]

> @@ -1075,11 +1182,25 @@ static int ax88179a_rx_fixup(struct usbnet *dev, =
struct sk_buff *skb)
>  			__vlan_hwaccel_put_tag(ax_skb, htons(ETH_P_8021Q), vlan_tag);
>  		}
> =20
> +		if (pkt_desc & AX179A_RX_PD_PTP) {
> +			u64 ts_l, ts_h;
> +
> +			if (pkt_desc_ptr + 2 >=3D metadata_end)
> +				goto err;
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
Does jumping to err when pkt_desc_ptr + 2 >=3D metadata_end leak ax_skb?
ax_skb was allocated just above via netdev_alloc_skb_ip_align(), and the
err label returns 0 without freeing it.

[Severity: Medium]
Can the metadata bounds checks here read past metadata_end into the
trimmed rx_hdr trailer?

At next_pkt, if (pkt_desc_ptr > metadata_end) allows
pkt_desc_ptr =3D=3D metadata_end to enter the next while (pkt_cnt--)
iteration and read rx_hdr as a packet descriptor.  In addition, neither
hdr_off nor skb->len is guaranteed to be 8-byte aligned, so
pkt_desc_ptr + 2 >=3D metadata_end checks the start of ts_h rather than
its end (pkt_desc_ptr + 3), allowing 1 to 7 bytes past metadata_end to
be read.  Comparing __le64 *pkt_desc_ptr against u64 *metadata_end also
introduces a sparse endianness type mismatch.

[ ... ]

> @@ -1123,6 +1245,33 @@ static struct sk_buff *ax88179a_tx_fixup(struct us=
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
> +			ptp_skb =3D skb_dequeue(&ax179_data->ptp->tx_skbs);
> +			if (ptp_skb)
> +				dev_kfree_skb_any(ptp_skb);
> +		}
> +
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
> +		if (ax179_data->chip_version =3D=3D AX_VERSION_AX88179A)
> +			schedule_work(&ax179_data->ptp->req_tx_timestamp);
> +	}
> +
>  	if (skb_cloned(skb) || !(headroom >=3D sizeof(tx_desc) && tailroom >=3D=
 padding_size)) {
>  		ax_skb =3D skb_copy_expand(skb, sizeof(tx_desc), padding_size, flags);
>  		dev_kfree_skb_any(skb);

[Severity: Medium]
Should the TX and RX timestamping hooks honor ptp->tx_tstamp and
ptp->rx_tstamp?  ax88179a_tx_fixup() only checks ax179_data->ptp and
ax88179a_rx_fixup() unconditionally calls ax88179a_process_rx_ts(), so
disabling hardware timestamping via ndo_hwtstamp_set has no effect.  On
AX88179A, ax88179a_ptp_config() also resets both tx_tstamp and rx_tstamp
to true on every link-up, clobbering user configuration.

[Severity: Critical]
Can ax88179a_tx_fixup() free SKBs from ptp->tx_skbs while
ax88279_process_tx_ts() is walking the queue without holding
tx_skbs.lock?

ax88179a_tx_fixup() unlinks and frees SKBs under ptp->tx_skbs.lock via
ax88179a_ptp_age_out_skbs() and skb_dequeue(), while the workqueue
handler ax88279_process_tx_ts() walks ptp->tx_skbs unlocked and without
taking SKB references:

CPU0 (TX softirq)                 CPU1 (kworker)
                                  ax88279_process_tx_ts()
                                    skb_queue_walk_safe(&ptp->tx_skbs, ...)
                                      match_ptp_ts(..., skb, ...)
                                        mutex_lock(&ptp_info_buf_mutex)
ax88179a_tx_fixup()
  skb_dequeue(&ptp->tx_skbs)
  dev_kfree_skb_any(skb)
                                        skb_tstamp_tx(skb, ...)
                                          <-- use-after-free

Because sock_set_timestamping(SOF_TIMESTAMPING_TX_HARDWARE) needs no
privileges and PTP is enabled unconditionally, an unprivileged local user
can trigger this use-after-free.

[Severity: High]
Does keeping matched SKBs in ptp->tx_skbs cause all TX timestamps after
the first packet to be dropped?

ax88279_process_tx_ts() ignores the return value of match_ptp_ts() and
never unlinks or frees matched SKBs from ptp->tx_skbs.  Because
match_ptp_ts() unconditionally advances ptp_info_buf_tail on every
non-matching entry, the retained first SKB drains ptp_info_buf all the
way to ptp_info_buf_head on the next work run before the loop reaches the
second SKB, discarding later timestamps and pinning matched socket SKBs
until a future timestamped TX ages them out or the device unbinds.

[Severity: Medium]
Is setting SKBTX_IN_PROGRESS here too late to suppress duplicate software
TX timestamps?  usbnet_start_xmit() calls skb_tx_timestamp(skb) before
invoking info->tx_fixup(), so __skb_tstamp_tx() never sees
SKBTX_IN_PROGRESS and emits a spurious software TX timestamp whenever a
socket requests both hardware and software TX timestamping without
SOF_TIMESTAMPING_OPT_TX_SWHW.

[Severity: High]
Does returning NULL when skb_clone() fails leak the original skb?
Because usbnet_start_xmit() overwrites its local skb pointer with the
return value of tx_fixup() and jumps to not_drop under FLAG_MULTI_PACKET,
tx_fixup() owns skb and must call dev_kfree_skb_any(skb) before returning
NULL; otherwise the socket-owned SKB and its wmem accounting are
permanently leaked.

[Severity: High]
Does writing jiffies to skb->cb after skb =3D ptp_skb leave the queued
original skb->cb uninitialized?  jiffies is written into the clone
(which is freed right after skb_copy_expand()), while the original skb
queued on ptp->tx_skbs retains stale upper-layer bytes in skb->cb.  When
ax88179a_ptp_age_out_skbs() later compares *(unsigned long *)skb->cb +
AX88179A_PTP_TIMEOUT against jiffies, it either immediately frees fresh
PTP SKBs or aborts aging for the whole queue.  The timestamp should be
written to the original skb before skb_queue_tail().

[Severity: Low]
Is skb_clone() redundant here?  Because skb is replaced with ptp_skb,
skb_cloned(skb) on the next line is always true, so skb_copy_expand()
unconditionally allocates a copy and immediately frees ptp_skb.  Calling
skb_copy_expand() directly from the original skb before queueing it
avoids the extra clone allocation and free on every timestamped packet.

[Severity: Medium]
If skb_copy_expand() fails under memory pressure, does the untransmitted
original skb stay orphaned in ptp->tx_skbs?  Because skb_queue_tail()
and schedule_work(&ax179_data->ptp->req_tx_timestamp) run before
skb_copy_expand(), an OOM failure drops the TX frame while leaving the
original socket SKB pinned in tx_skbs and triggering a spurious poll.

[Severity: Medium]
Can scheduling req_tx_timestamp here cause AX88179A to miss TX
timestamps?  schedule_work() runs before skb_copy_expand() and before
usbnet_start_xmit() submits the bulk-OUT URB, and ax88179a_ptp_read_ts()
performs a single AX_PTP_TIMESTAMP_REQ read with no retry when count =3D=3D
0, so the worker can poll before the frame is transmitted and lose the
timestamp.

[Severity: Medium]
Does scheduling the one-shot req_tx_timestamp worker before
usb_alloc_urb() and usb_submit_urb() in usbnet_start_xmit() race with
wire transmission on SMP systems?  If ax88179a_ptp_read_ts_work() runs on
another CPU before the URB reaches the AX88179A and the packet leaves the
PHY, the single non-blocking AX_PTP_TIMESTAMP_REQ read returns no entries
and the timestamp is missed until another PTP packet triggers a poll or
the SKB ages out after AX88179A_PTP_TIMEOUT.

[Severity: Medium]
Can req_tx_timestamp scheduled here race with ax88179a_mac_link_up() over
ptp->ep4_buf?  Both ax88179a_ptp_read_ts_work() and
ax88179a_mac_link_up() call ax88179a_ptp_read_ts(), which populates
ptp->ep4_buf via ax88179_read_cmd() before taking ptp_info_buf_mutex,
allowing one caller to overwrite ep4_buf while the other is reading
ptp_info records from it.

[Severity: Medium]
Can a transient USB error or short read in ax88179a_ptp_read_ts() (run by
req_tx_timestamp) break the interface or enqueue stale timestamps?  Any
negative error from ax88179_read_cmd() unconditionally calls
netif_device_detach(dev->net), detaching the device even on recoverable
errors like -EPIPE or -ETIMEDOUT, and a short positive read leaves stale
ptp_info_179a entries in ep4_buf that are re-enqueued into ptp_info_buf.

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
Should ax88179a_stop() also cancel process_ptp_info_buf and purge
ptp->tx_skbs?  Without cancel_work_sync(&ax179_data->ptp->process_ptp_info_=
buf)
and skb_queue_purge(&ax179_data->ptp->tx_skbs), ax88279_process_tx_ts()
can continue running after ndo_stop() returns, and any queued socket SKBs
remain pinned in tx_skbs while the interface is down.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-ptp-v2-0-2=
b0785e3c0e1@birger-koblitz.de?part=3D3
