Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802641;
	b=1xTH0+5tCFXj4EXNTF6zon/fDwlxkZAqHCNL6zNFEiKmKbqrE1HtesvYydztW1Wcf8o2
	 kXMuRZFKyLaH5bGdL7pFgY5xJAznc8bKMuCvpEwhuEDJnCRJB3QG0+boq/Nm6m79JMxGO
	 8jociQHKCnNxHaqAhMe5dA35QnYN039h1C2d3pVjBQvcXjmW/MQooBY8EpnVThsoCBfP2
	 PhGdAN9dqp8LD9ThV3yp7Dz++t23Jq5v8XN//qHrqDhSQfQocDh5sa52KX1+0BtWOt7Cq
	 MIVzeIA8suGv+wCdaC/Jt2PjoQtBOyMFlIAImYKMok8LQbRk9MLSkMzINiKp3985PUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802641;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oHnfkJpEwenh6LRx6NEH+kBjE29MiIepOPdtbHNWJp8=;
	b=R5mccbieQmq5OzlAgybD71zybfaUghp71GqB1RZPLqV9hMBj2R0QGD6SJMGx/VT9VUCb
	 pmW/cCl+7LwL1zbEV62ifYCMZ1DdGFMiRUx7k6KuF031MAUbmdDtBQMPN2EmCVDMrzvR0
	 j2UScnFwJW4sIyJSomwPtbRftI8/skcfd7udcwWKtO5+xSG49S8DXdTPiW3PlTo2AjsIQ
	 haLNToJxuTfKaa+UVRzChF8SbDyfn2qa2Nsn50LMDY1R53J1tT2Y+U9OnxCRNb0MzD3G2
	 eEbYj9gUGC+DUbsPVst8vZ9r9IDqHw2ROsfAwLvY/9VH/zyT3RIFHoAkt7Zy1s29iBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNv5kt5m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A91606A338
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DNv5kt5m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2D581F0092B;
	Wed,  9 Dec 2026 07:50:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802640;
	bh=oHnfkJpEwenh6LRx6NEH+kBjE29MiIepOPdtbHNWJp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DNv5kt5m+bwNksCOa2zJZe++PAoXwL12A5KX4thqw3zd7tlg7LGEm2zvHa31vPy3L
	 LRbR1BxYnP/X5zz0849RLhCbGHxtoJQ4RDHQYHBj0LlKRK4oJy/rA9p6yPykbgOkDu
	 cLfsdjTx1U4Ct689wd2hPalVv8HfDDWX/3FYhjsexLbK8yUV2w7TNBGZNrFatNw7OP
	 Mr9PDOiPXsxElU4Ewj/OJuUhUgc8hMO4PezYsnpIuvUoysJSe89o1no/NFlwKumjKg
	 ISsZSHkdNA9JCshjIiSS4NVZbvSpcrUd/RmFjZXWb7LdMQnIVUQ+x4abJdZpM23xh8
	 AW2nQN3efXxlw==
Message-ID: <sashiko-outbox-258291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 2/2] net: usb: ax88179: Support
 NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-fcs-v6-2-373023f21361@birger-koblitz.de>
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
 <20261208-fcs-v6-2-373023f21361@birger-koblitz.de>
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
Date: Wed, 09 Dec 2026 07:50:40 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: usb: ax88179: spin_lock() on rx_ctl_lock deadlocks with
  softirq
- [High] net: usb: ax88179: runtime PM deadlock in ax88179_suspend()
- [Medium] net: usb: ax88179: incomplete and racy set_multicast
  cancellation
- [Medium] net: usb: ax88179: unserialized USB writes to AX_RX_CTL
  across writers
- [Medium] net: usb: ax88179: deferred multicast work can re-enable RX
  after stop()
- [Medium] net: usb: ax88179: ax88179a_set_features() leaks rxctl update
  on error
- [Medium] net: usb: ax88179: live RXFCS/RXALL toggle races with
  ax88179a_rx_fixup()
- [Medium] net: usb: ax88179: ax88179a_rx_checksum() trusts L2-errored
  RXALL frames
- [Low] net: usb: ax88179: length-rejected frames uncounted in
  ax88179a_rx_fixup()
- [Low] net: usb: ax88179: RXALL enables DROPCRCERR and over-allocates
  ax_skb
--

commit 9b7ab7252e027d74394b67d7ca2722039fc00996
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

This commit adds NETIF_F_RXFCS and NETIF_F_RXALL support for AX88179A
devices, moves multicast register writes to a work item with rx_ctl_lock
protecting ax88179_data->rxctl, and adds RX error and drop counters in
ax88179a_rx_fixup().

> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178=
a.c
> index 88dce368eacfe..bb101a96596d6 100644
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
Can cancel_work_sync(&priv->set_multicast) deadlock with USB runtime
autosuspend on legacy AX88179 devices?

autosuspend                         kworker
rpm_suspend(&udev->dev)
  /* udev->dev is RPM_SUSPENDING */
  ax88179_suspend()
    cancel_work_sync(set_multicast)
                                    ax88179_deferred_multicast_write()
                                      ax88179_write_cmd() /* in_pm =3D=3D 0=
 */
                                        usbnet_write_cmd()
                                          usb_autopm_get_interface()
                                            rpm_resume(&udev->dev)
                                              <-- waits for RPM_SUSPENDING
    <-- waits for kworker

ax88179_driver enables .supports_autosuspend =3D 1, and ax88179_stop() does=
 not
cancel set_multicast before usbnet_stop() drops the interface autopm
reference.  Because in_pm is still false before ax88179_set_pm_mode(dev,
true), the worker calls usbnet_write_cmd() instead of usbnet_write_cmd_nopm=
(),
leaving both tasks blocked indefinitely in TASK_UNINTERRUPTIBLE.

[ ... ]

> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
> index 8b9fafb7139a4..61d393018e04c 100644
> --- a/drivers/net/usb/ax88179_lib.c
> +++ b/drivers/net/usb/ax88179_lib.c

[ ... ]

> @@ -347,6 +329,21 @@ int ax88179_set_eeprom(struct net_device *net, struc=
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
> +	spin_lock(&data->rx_ctl_lock);
> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
> +	spin_unlock(&data->rx_ctl_lock);

[Severity: High]
Can acquiring rx_ctl_lock with plain spin_lock() deadlock with softirq?

ax88179_deferred_multicast_write()
  spin_lock(&data->rx_ctl_lock)
  <softirq>
    igmp6_group_added() -> dev_mc_add() -> __dev_set_rx_mode()
      ax88179_set_multicast()
        spin_lock_bh(&data->rx_ctl_lock)  <-- spins forever

ax88179_set_multicast() runs in BH/softirq context under netif_addr_lock_bh=
().
ax88179a_set_features() and ax88179a_reset() also take rx_ctl_lock with pla=
in
spin_lock(), so all three process-context callers need spin_lock_bh() and
spin_unlock_bh().

> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> +
> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxc=
tl));
> +}

[Severity: Medium]
Can concurrent USB writes to AX_RX_CTL execute out of order and leave hardw=
are
out of sync with data->rxctl and dev->net->features?

CPU0 (kworker)                      CPU1 (ethtool -K)
ax88179_deferred_multicast_write()
  val =3D READ_ONCE(data->rxctl)
                                    ax88179a_set_features()
                                      update data->rxctl
                                      ax88179_write_u16(AX_RX_CTL, new)
                                    dev->features =3D features
  ax88179_write_u16(AX_RX_CTL, val) <-- overwrites AX_RX_CTL_DROPCRCERR

rx_ctl_lock only protects in-memory updates and is dropped before the block=
ing
USB transfers.  When hardware AX_RX_CTL_DROPCRCERR disagrees with
dev->net->features, ax88179a_rx_fixup() either truncates 4 payload bytes or
passes 4 FCS bytes as payload on every frame.

The same unserialized writes also race with ax88179a_mac_link_up() (which
stops RX under medium_status_mutex while reconfiguring link registers),
ax88179a_reset() (called from ax88179a_resume() before rtnl_lock()), and
ax88179_link_reset().  In addition, reading data->rxctl outside rx_ctl_lock
after copying m_filter can pair an updated AX_RX_CTL_AM bit with an older
multicast hash table.  Using ndo_set_rx_mode_async together with a mutex
around hardware AX_RX_CTL writes would avoid both the custom work item and
out-of-order register writes.

[ ... ]

> @@ -389,16 +386,15 @@ void ax88179_set_multicast(struct net_device *net)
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
Is set_multicast cancelled on all suspend and stop paths and prevented from
being re-queued?

ax88179a_suspend() and ax88179_stop() do not cancel set_multicast at all, so
deferred writes can run mid-suspend while in_pm is toggled or after a legacy
interface stops.  In ax88179_suspend(), usbnet_suspend() calls
netif_device_detach() and immediately netif_device_attach(), leaving IFF_UP
and netif_device_present() true so ax88179_set_multicast() can re-queue work
after cancel_work_sync().  Because ax88179_deferred_multicast_write() does =
not
check netif_running() or suspend state, it can write AX_RX_CTL_START back to
stopped or suspended hardware.

[ ... ]

> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179=
a_devices.c
> index 7192674690749..1541a841999c3 100644
> --- a/drivers/net/usb/ax88179a_devices.c
> +++ b/drivers/net/usb/ax88179a_devices.c

[ ... ]

> @@ -780,6 +782,27 @@ static int ax88179a_set_features(struct net_device *=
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

[Severity: Low]
Does NETIF_F_RXALL need AX_RX_CTL_DROPCRCERR set in hardware?

Commit "net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent"
documents that AX_RX_CTL_DROPCRCERR only keeps the 4-byte FCS attached and
does not affect whether corrupt frames are dropped, matching the inline
comment here.  Coupling AX_RX_CTL_DROPCRCERR and fcs_trailer to NETIF_F_RXA=
LL
in ax88179a_set_features(), ax88179a_reset(), and ax88179a_rx_fixup() forces
the adapter to transfer 4 unused FCS bytes per frame when NETIF_F_RXALL is
enabled without NETIF_F_RXFCS, and causes an unnecessary live FCS-framing
switch when toggling rx-all.  In ax88179a_rx_fixup(),
netdev_alloc_skb_ip_align(dev->net, pkt_len) is also called before subtract=
ing
fcs_trailer, over-allocating every ax_skb by ETH_FCS_LEN in that mode.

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

[Severity: Medium]
Should ax179_data->rxctl be rolled back if ax88179_write_u16() fails?

__usbnet_write_cmd() can return -ENOMEM from kmemdup() while the USB device
remains healthy, and __netdev_update_features() leaves dev->features unchan=
ged
on a negative return.  Because ax179_data->rxctl keeps the new
AX_RX_CTL_DROPCRCERR bit, the next multicast update or ax88179a_mac_link_up=
()
writes it to hardware and permanently desynchronizes hardware FCS framing f=
rom
dev->net->features in ax88179a_rx_fixup().

[ ... ]

> @@ -1039,9 +1070,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, s=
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
Can toggling NETIF_F_RXFCS or NETIF_F_RXALL on a running interface misframe
in-flight RX packets?

CPU0 (ethtool -K)                   CPU1 (RX BH)
__netdev_update_features()
  ax88179a_set_features()
    clear AX_RX_CTL_DROPCRCERR
    /* hardware stops adding FCS */
                                    ax88179a_rx_fixup()
                                      /* dev->features still has RXALL */
                                      fcs_trailer =3D ETH_FCS_LEN
                                      pkt_len -=3D fcs_trailer
                                        <-- truncates 4 payload bytes
  dev->features =3D features

__netdev_update_features() updates dev->features only after ndo_set_feature=
s()
returns, and ax88179a_set_features() changes hardware FCS framing without
draining in-flight bulk-in URBs.  The plain 64-bit load of dev->net->featur=
es
without READ_ONCE() is also a data race and can tear on 32-bit architecture=
s.

[ ... ]

> @@ -1050,10 +1086,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, =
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
>  			skb_pull(skb, pkt_len_plus_padd);
> =20
> +			if (pkt_desc & AX179A_RX_PD_DROP)
> +				dev->net->stats.rx_dropped++;
> +
>  			/* Next RX Packet Descriptor */
>  			pkt_desc_ptr++;
>  			continue;
>  		}

[Severity: Low]
Are frames rejected by the pkt_len bounds checks left uncounted when
AX179A_RX_PD_RX_OK is set and AX179A_RX_PD_DROP is clear?

Neither rx_length_errors, rx_errors, nor rx_dropped is incremented on that
path, and because ax88179a_rx_fixup() returns 1, rx_process() in usbnet.c d=
oes
not count them either.

> @@ -1063,6 +1109,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, st=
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
Should ax88179a_rx_checksum() be skipped for L2-errored frames admitted und=
er
NETIF_F_RXALL?

With NETIF_F_RXALL and default-on NETIF_F_RXCSUM, frames with
AX179A_RX_PD_DROP set or AX179A_RX_PD_RX_OK clear now reach
ax88179a_rx_checksum() and are passed up to the full stack via
usbnet_skb_return().  Because ax88179a_rx_checksum() checks only negative
L3/L4 error bits with no positive checksum-verified status bit, any L2-erro=
red
TCP or UDP frame where the hardware skipped checksum validation could be
marked CHECKSUM_UNNECESSARY and deliver corrupted payloads to sockets.  Gat=
ing
ax88179a_rx_checksum() on (pkt_desc & AX179A_RX_PD_RX_OK) && !(pkt_desc &
AX179A_RX_PD_DROP) leaves them as CHECKSUM_NONE so the stack verifies them =
in
software while still delivering them to packet capture.

[ ... ]

> @@ -1262,6 +1315,7 @@ static int ax88179a_stop(struct usbnet *dev)
>  	struct ax88179_data *ax179_data =3D dev->driver_priv;
>  	u16 reg16 =3D 0;
> =20
> +	cancel_work_sync(&ax179_data->set_multicast);
>  	phylink_stop(ax179_data->phylink);

[Severity: Medium]
Can set_multicast be re-queued during ax88179a_stop() and re-enable
AX_RX_CTL_START after RX is stopped and the PHY is powered down?

CPU0                                CPU1
__dev_close_many()
  ax88179a_stop()
    cancel_work_sync(set_multicast)
                                    dev_mc_add()
                                      __dev_set_rx_mode() /* IFF_UP still s=
et */
                                        ax88179_set_multicast()
                                          schedule_work(set_multicast)
    ax88179_write_u16(AX_RX_CTL, 0)
    power down PHY
  netif_set_up(dev, false)
                                    kworker: ax88179_deferred_multicast_wri=
te()
                                      ax88179_write_u16(AX_RX_CTL, rxctl)
                                        <-- sets AX_RX_CTL_START again

__dev_close_many() clears IFF_UP only after ndo_stop() returns, and
__dev_set_rx_mode() checks IFF_UP rather than netif_running().  Because
ax88179_deferred_multicast_write() writes data->rxctl unconditionally witho=
ut
checking netif_running(), a concurrent multicast update under
netif_addr_lock_bh() can re-enable RX on the stopped interface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-fcs-v6-0-3=
73023f21361@birger-koblitz.de?part=3D2
