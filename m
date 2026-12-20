Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727465;
	b=ErnR8ALT+4+/Bayh8Vu7EVfEkSuVc6GwlqNrsUzEcp8dN0wq2wvLUGhnkDeSpNs6MHO0
	 /M95sUTg/ERjFeRDAnX/Km72rVL31Dzc/vVEs24HeQpKeSXNMaRCzlYB8VCAHqtKVhmU6
	 YNcLfT1VI9O/yekXJzcLiBKPKkeIC0aEch3uYSUZbIzncLdJnbiLC7DjJ78itNWNiP9N0
	 XVr2WSFSi6heZLe+FBA/e9AORh/H1MPWN/mxBUt9NNc2mGfcRP1PXj8qV5Mz4FQCZBnnE
	 nP+hxNyhmVsEkHtOIhwp/qnJzAkGJnFh7WK+e4sC7RL7YLo3wcEnn1hExmcmw03/5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727465;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+C5rHtPZ0xsUhS3UO+41u0gE04Js1YoCvjAj707kxos=;
	b=nJ3bcF5xAtmex0bbVue4Nmr+h/6QbVSIahTCBOmZ9M2btRsV5xSjVkYfL16bwWEgYXcB
	 osvYCA2exgCmopaiotE6jbG75EnfrfyQL9ivdMUZ9SCdiRQDfbWjLtARffhS7jvGHkJuJ
	 mTtjRajMGWSs9S2BC671AhqFLV8QL3TI1jDhDWK+5rpB2+Wsy+nDJWX9z8BydRLj5pY5f
	 lGjSlxg6JkWxJ1GjW2L0Ee3ehVcLU56mtLz46zp960yNSZNJ6Df2bXfMPxMDhrIAl/fa9
	 FEeb+Wuotll0jZPXOxLmj+QZwiGracSYroe2k1js6IUNv32CsYmvjOg7fu20E91THJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS2LkSEV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D192606A337;
	Sun, 20 Dec 2026 00:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS2LkSEV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36DA11F000DB;
	Sun, 20 Dec 2026 00:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727464;
	bh=+C5rHtPZ0xsUhS3UO+41u0gE04Js1YoCvjAj707kxos=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NS2LkSEV2/i1HDRDponkSFW8j79wFuLT176L1QyGuBDnt/zWSefCozR6thiXOYZpS
	 QTB3tqKr7Ts5vAfrCkonrSPd9KZPso9ffCzo33ZiXBiNgtcKie6KIr5EUiv/WEpy38
	 l1gdN0XFh1x/Pv6aYmf+6yLjrmPbqNd57rZBbCkTZ3tIm0nMWEvmLuyqyZFcu6M5t9
	 vvviX8ylVGSfmC6srsb1eiYWCft/3PXUJ1SszNVAZTbUJNNz28rQ8LI/I8ao/55pgL
	 GDUhlSvoMy/alMXBE+fctjLm8BeyacSjlvWB7NnwyGtpg5e67RLdHXTNiEv+khAr6H
	 FaS/q5s4RszfA==
Subject: Re: [PATCH net-next v8 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
From: netdev-bot+sashiko@kernel.org
To: mail@birger-koblitz.de
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
Date: Sun, 20 Dec 2026 00:44:23 +0000
Message-ID: <179772746373.3147.9125246922098156345@kernel.org>
In-Reply-To: <20261217-fcs-v8-2-ff94e9fd3421@birger-koblitz.de>
References: <20261217-fcs-v8-2-ff94e9fd3421@birger-koblitz.de>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 2 · Low: 7

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In ax88179_suspend() (drivers/net/usb/ax88179_178a.c:87), the
  patch adds cancel_work_sync(&priv->set_multicast).
- [High] net: usb: ax88179: softirq deadlock on rx_ctl_lock using
  spin_lock()
- [Medium] The patch adds cancel_work_sync(&set_multicast) to
  ax88179_suspend(), ax88179_stop(), ax88179_unbind(), ax88179a_stop()…
- [Medium] The patch treats AX_RX_CTL_DROPCRCERR (0x0100,
  ax88179_lib.h:66) as 'keep FCS on received frames'.
- [Low] In ax88179a_set_features() (ax88179a_devices.c:788-808), the new
  DROPCRCERR value is committed to the shadow with…
- [Low] ax88179_stop(), ax88179a_stop() and ax88179_suspend() call
  cancel_work_sync(&set_multicast) at the start, but nothing then stops…
- [Low] Whether a received frame ends with an FCS depends on the
  AX_RX_CTL value when the MAC received it, but ax88179a_rx_fixup()…
- [Low] reg_update_sync_mutex is documented as 'protect against register
  write races', but it only wraps some AX_RX_CTL writers: the deferred…
- [Low] ax88179_deferred_multicast_write() (ax88179_lib.c:341-348) copies
  the hash filter out of dev->data while holding rx_ctl_lock.
- [Low] The new hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL is gated
  only on chip_version == AX_VERSION_AX88179A…
- [Low] net: usb: ax88179: broken RX error and drop stats in
  ax88179a_rx_fixup()

--

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This patch adds NETIF_F_RXFCS and NETIF_F_RXALL support for the AX88179A.
ax88179a_rx_fixup() now accounts for a trailing FCS and counts dropped and
CRC-error frames. ax88179_set_multicast() register writes move to a work
item so the rxctl shadow can be protected by a new rx_ctl_lock, and
ax88179_write_cmd_async() is removed.

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
> index 88dce368eacfe..7393610924ab3 100644
> --- a/drivers/net/usb/ax88179_178a.c
> +++ b/drivers/net/usb/ax88179_178a.c
> @@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, pm_message_t message)
>  	u16 tmp16;
>  	u8 tmp8;
>  
> +	cancel_work_sync(&priv->set_multicast);

[Severity: High]
Can this cancel_work_sync() deadlock with the worker during runtime
autosuspend on the legacy AX88179/AX88178A devices?

ax88179_driver sets .supports_autosuspend = 1, and this driver holds no PM
usage reference while bound. With power/control=auto, an idle interface
that is up can be runtime suspended:

usb_runtime_suspend()
  usb_suspend_both(udev, PMSG_AUTO_SUSPEND)
    ax88179_suspend_wrapper()
      ax88179_suspend()
        cancel_work_sync(&priv->set_multicast)

Suppose ax88179_set_multicast() queued the work just before this, for
example from an IPv6 MLD join. The worker can then reach
usb_autopm_get_interface() after the usb_device has entered
RPM_SUSPENDING:

ax88179_deferred_multicast_write()
  usb_autopm_get_interface(dev->intf)
    rpm_resume(intf)
      rpm_resume(parent, 0)
        waits for the parent suspend to finish

The interface has no runtime PM callbacks, so the resume goes straight to
the parent. That call sleeps until the suspend completes. The suspend
callback, meanwhile, is waiting in cancel_work_sync() for this same work.

Once this happens, usbnet_stop() would also block in
usb_autopm_get_interface() while holding RTNL.

Before this patch the multicast writes used usbnet_write_cmd_async(), which
takes no autopm reference, and nothing in the suspend path waited on driver
work.

>  	ax88179_set_pm_mode(dev, true);
>  
>  	usbnet_suspend(intf, message);

[ ... ]

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 8b9fafb7139a4..dbaa6f4751ad6 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c

[ ... ]

> @@ -347,6 +329,29 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
>  	return ret;
>  }
>  
> +void ax88179_deferred_multicast_write(struct work_struct *param)
> +{
> +	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
> +	struct usbnet *dev = data->dev;
> +	u8 m_filter[AX_MCAST_FLTSIZE];
> +
> +	mutex_lock(&data->reg_update_sync_mutex);
> +	if (usb_autopm_get_interface(dev->intf) < 0)
> +		goto out;
> +
> +	spin_lock(&data->rx_ctl_lock);
> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
> +	spin_unlock(&data->rx_ctl_lock);
> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));

[Severity: High]
rx_ctl_lock is taken with spin_lock_bh() in ax88179_set_multicast(),
but the other three users take it with plain spin_lock() and leave
bottom halves enabled:

  ax88179_deferred_multicast_write(), from system_percpu_wq
  ax88179a_set_features(), under RTNL from ethtool -K
  ax88179a_reset(), from usbnet_open() and the resume path

ax88179_set_multicast() is the ndo_set_rx_mode callback. It is reached
through __dev_set_rx_mode() from dev_mc_add(), dev_uc_add() and upper
device address syncing.

Suppose one of those callers runs in softirq context while a process
context holder above has the lock on the same CPU. spin_lock_bh() in
ax88179_set_multicast() would then spin on a lock owned by the task it
interrupted, and that CPU hangs. Lockdep would flag the inconsistent
SOFTIRQ-ON-W / IN-SOFTIRQ-W usage as soon as both contexts have been
seen.

The critical sections are tiny: a memcpy() of the 8 byte filter from
dev->data, or a few bit operations on rxctl. Switching all three sites
to spin_lock_bh() / spin_unlock_bh() seems cheap. Is there a reason
the process context paths use the non-bh variant?

[Severity: Low]
The filter is copied out of dev->data under rx_ctl_lock, but data->rxctl
is read here after the lock has been dropped. ax88179_set_multicast()
updates both together under spin_lock_bh(&data->rx_ctl_lock).

If another ax88179_set_multicast() runs between the memcpy() and this
READ_ONCE(), can the hardware end up with the filter from one update and
the AM/AMALL/PRO bits from the next?

The re-queued work would program a matching pair on its next run, so this
looks transient. Would it make sense to read rxctl inside the same
critical section?

> +
> +	usb_autopm_put_interface(dev->intf);
> +out:
> +	mutex_unlock(&data->reg_update_sync_mutex);
> +}

[ ... ]

> @@ -389,16 +394,15 @@ void ax88179_set_multicast(struct net_device *net)

[ ... ]

>  	WRITE_ONCE(data->rxctl, rxctl);
> -	ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
> -				2, 2, &data->rxctl);
> +
> +	spin_unlock_bh(&data->rx_ctl_lock);
> +
> +	/* defer register writes to a sleepable context */
> +	schedule_work(&data->set_multicast);
>  }

[Severity: Low]
The work is queued here unconditionally. ax88179_stop(), ax88179a_stop()
and ax88179_suspend() call cancel_work_sync() first. What prevents the
work from being queued again right after the cancel?

__dev_close_many() clears IFF_UP only after ndo_stop returns:

net/core/dev.c:__dev_close_many() {
    ...
		if (ops->ndo_stop)
			ops->ndo_stop(dev);

		netif_rx_mode_cancel_retry(dev);
		netif_set_up(dev, false);
    ...
}

__dev_set_rx_mode() only checks IFF_UP and netif_device_present(). Two
kinds of caller can still reach ax88179_set_multicast() after the cancel:
dev_mc_add() from IPv6 MLD, which runs under idev->mc_lock without RTNL,
and any call made before usbnet_suspend() detaches the netdev.

The re-queued ax88179_deferred_multicast_write() checks neither
netif_running() nor any stopping state. Could it then write AX_MULFLTARY
and the shadow rxctl, with AX_RX_CTL_START still set, after
ax88179a_stop() has written AX_RX_CTL to 0 and powered down the PHY?

Unbind cancels again before kfree(), and ax88179a_reset() reprograms the
register on the next open. The impact is limited to stray register writes
on a closed interface.

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
> index 7192674690749..46a34acb932f7 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c
> @@ -600,9 +600,11 @@ static void ax88179a_mac_link_up(struct phylink_config *config,
>  	if (dev->net->mtu > 1500)
>  		mode |= AX_MEDIUM_JUMBO_EN;
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_MEDIUM_STATUS_MODE, 2, mode);
> +	mutex_unlock(&ax179_data->medium_status_mutex);
>  
> +	mutex_lock(&ax179_data->reg_update_sync_mutex);
>  	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
> -	mutex_unlock(&ax179_data->medium_status_mutex);
> +	mutex_unlock(&ax179_data->reg_update_sync_mutex);

[Severity: Low]
reg_update_sync_mutex is documented as "protect against register write
races", but in ax88179a_mac_link_up() it only covers this final restore.
The STOP write at the top of the function, and the reconfiguration that
follows it, run without the mutex:

	/* Stop RX/TX for link configuration */
	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);

The AX_RX_CTL writes in ax88179a_reset() (also used from resume),
ax88179a_stop() and ax88179_link_reset() are outside it as well.

ax88179a_mac_link_up() runs from the phylink resolve worker, not under
RTNL. The new block in ax88179a_set_features() runs under RTNL and writes
rxctl with AX_RX_CTL_START. Can that write land between the STOP write and
the end of the MAC/bulk-in reconfiguration, so that RX starts part way
through link setup?

AX88179A_MAC_PATH stays 0 until the end and the final locked write
restores the shadow, so the effect may be small. Before this patch,
set_features never touched AX_RX_CTL.

[ ... ]

> @@ -780,6 +784,29 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
>  		if (ret < 0)
>  			return ret;
>  	}
> +
> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
> +		u16 rxctl;
> +
> +		mutex_lock(&ax179_data->reg_update_sync_mutex);
> +		spin_lock(&ax179_data->rx_ctl_lock);
> +		rxctl = READ_ONCE(ax179_data->rxctl);
> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> +			rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */

[Severity: Medium]
Is AX_RX_CTL_DROPCRCERR really the control that keeps the FCS? The name
suggests it drops frames with CRC errors. The other users of the bit don't
treat it as keeping the FCS.

ax88179_reset() always sets it for the legacy AX88179, and
ax88179_rx_fixup() never strips an FCS (it copies pkt_len - 2).

AX88279 always has it set in ax88179a_reset() and ax88179_set_multicast().
It goes through the same ax88179a_rx_fixup(), but never gets RXFCS/RXALL,
so fcs_trailer stays 0 for it.

Within ax88179a_rx_fixup(), the same programmed bit therefore means no FCS
on AX88279 and FCS present on AX88179A.

Suppose the macro name is right. Enabling rx-all would then make the
hardware drop the bad-CRC frames that rx-all is meant to pass. With rx-all
on and rx-fcs off, "pkt_len -= fcs_trailer" would cut 4 bytes of real
payload from every frame. With rx-fcs on, the stack would be told the last
4 payload bytes are an FCS.

If the new comment is right instead, AX88279 frames carry an FCS today
that nothing handles.

The driver also has separate FCS related bits (AX_GMII_CRC_APPEND,
AX_MAC_MIQFFCTRL_DROP_CRC). Can the hardware meaning of 0x0100 be
confirmed?

> +		else
> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
> +		spin_unlock(&ax179_data->rx_ctl_lock);
> +
> +		if (!netif_running(net))
> +			rxctl &= ~AX_RX_CTL_START;
> +		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
> +		mutex_unlock(&ax179_data->reg_update_sync_mutex);
> +
> +		if (ret < 0)
> +			return ret;
> +	}

[Severity: Low]
The shadow is updated with WRITE_ONCE() before the register write, and it
isn't restored when ax88179_write_u16() fails. In that case
__netdev_update_features() logs "set_features() failed" and leaves
dev->features unchanged.

Later, ax88179_set_multicast() keeps DROPCRCERR for AX88179A, and both
ax88179_deferred_multicast_write() and ax88179a_mac_link_up() write the
shadow to the hardware. ax88179a_rx_fixup(), however, decides FCS handling
only from dev->net->features.

Could a failed control write here leave frames delivered with 4 extra
bytes, or with 4 bytes of payload trimmed? That would last until the
command is retried or ax88179a_reset() runs on the next open.

[ ... ]

> @@ -894,6 +925,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
>  	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
>  				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
>  
> +	if (ax179_data->chip_version == AX_VERSION_AX88179A)
> +		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;

[Severity: Low]
AX88772D devices report the same chip_version. is_ax88772d is only set
from bcdDevice 0x300 inside the AX_VERSION_AX88179A check. Is it intended
that rx-fcs and rx-all are also exposed on the AX88772D?

The 772D uses the same rx_fixup and the same AX_RX_CTL programming, so
this is probably fine. Does the 772D handle AX_RX_CTL 0x0100 the same way
as the AX88179A?

[ ... ]

> @@ -1039,9 +1075,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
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
Whether a frame carries an FCS depends on AX_RX_CTL at the time the MAC
received it. Here, though, fcs_trailer is derived from dev->net->features
at the time the URB is parsed.

ax88179a_set_features() reprograms AX_RX_CTL while RX is running and does
not flush in-flight URBs. dev->features is only updated by
__netdev_update_features() after ndo_set_features returns.

Around an ethtool -K rx-all toggle, can URBs already in dev->rxq or
dev->done be parsed under the wrong setting?

After enabling rx-all, the FCS would be delivered as payload, and
maximum-size frames would fail the length check. After disabling it, this
code would trim 4 bytes of real payload:

		if (!(features & NETIF_F_RXFCS))
			pkt_len -= fcs_trailer;

This should clear up once the in-flight URBs drain.

[ ... ]

> @@ -1262,6 +1320,7 @@ static int ax88179a_stop(struct usbnet *dev)
>  	struct ax88179_data *ax179_data = dev->driver_priv;
>  	u16 reg16 = 0;
>  
> +	cancel_work_sync(&ax179_data->set_multicast);
>  	phylink_stop(ax179_data->phylink);

[Severity: Medium]
ax88179a_stop() and ax88179a_unbind() now cancel set_multicast, and so
does ax88179_suspend() for the legacy chips, but ax88179a_suspend() does
not. Is that intentional for the AX88179A/AX88279/AX88772D?

system_percpu_wq isn't freezable. A work item queued by ndo_set_rx_mode
just before or during system suspend can therefore run during or after
ax88179a_suspend().

ax88179a_bind() takes pm_runtime_get_noresume(), so
usb_autopm_get_interface() in the worker succeeds and the control
transfers are actually issued.

Can ax88179_deferred_multicast_write() then write AX_MULFLTARY and
AX_RX_CTL (with AX_RX_CTL_START set) in the middle of the
phylink_suspend()/usbnet_suspend()/WoL sequence? If it runs after the
device is suspended, would it produce "Failed to write reg index"
warnings?

[ ... ]

> @@ -1050,10 +1091,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>  		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
>  			goto err;
>  
> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
> +		if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
> +			dev->net->stats.rx_crc_errors++;
> +			dev->net->stats.rx_errors++;
> +		}
> +
> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
> +		     !(features & NETIF_F_RXALL)) ||
> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
> +		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
>  			skb_pull(skb, pkt_len_plus_padd);
>  
> +			if (pkt_desc & AX179A_RX_PD_DROP)
> +				dev->net->stats.rx_dropped++;
> +
>  			/* Next RX Packet Descriptor */
>  			pkt_desc_ptr++;
>  			continue;

[Severity: Low]
The counter updates in this block look inconsistent with the
rtnl_link_stats64 definitions.

A descriptor with AX179A_RX_PD_RX_OK clear and AX179A_RX_PD_DROP set
is counted in rx_crc_errors and rx_errors by the first check. It is
then counted again in rx_dropped inside the discard branch. The uAPI
keeps rx_errors and rx_dropped as separate buckets, so one bad frame
ends up being reported twice.

The opposite case is also missed. A frame with RX_OK set and DROP
clear that fails the upper or lower pkt_len bound is pulled and
skipped without touching any counter. ax88179a_rx_fixup() still
returns 1, so rx_process() in usbnet doesn't account for it either.
The frame disappears silently.

The commit message says dropped packets are now counted. Was this
case meant to be covered?

Would it make sense to count the length failures as rx_length_errors
plus rx_errors? rx_dropped could then be bumped only for frames that
aren't already counted as receive errors.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217-fcs-v8-0-ff94e9fd3421%40birger-koblitz.de
