Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398129;
	b=JopxuA1PTsq9tu2mtiORqWcAPJeCkPUjOL5Ve9lmXYPrSV4be+k8OQ6iyOZaRfqfeydb
	 v30ardoaq5GLA6xdYgSPR35r6P5W8qCnIAk2JkSzXeQRYOpmQ7WlEI7NW/9mzkOPkg/pP
	 ZagBrBSf2NCb85TGyYbEx8i1zRI6qkNJkAUjrgN796NocZEN8TYzEAg9qBXEbMGNRZsGY
	 05r1JavChmMI7zZW3SOoPQUadQS2zDEL8+PiBCqyFB11pKMvhoTcUySRPgygpdd8UN2qL
	 4iqdqDE1Zy6gbAIZngsnwlZB0M3NeDM3Yo7xy5R2DdDDrjhI7rV+yfPgiR+icGXtrgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398129;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EJcqRhYRgt9YI46gJ/ND2pAzr5DI1tev8gwMT7sOVz0=;
	b=LES+K2vX40MVr0jg+VbhkxmO7Wf7A3FNcdAS7RAbxyLRZR6ecgC2AplwYroKTj7gOv4f
	 H2vQJks6oYuh/wjc6cXK9FjBxgizBUDAjtOiDEanWG0W59xIj7JxbUiSnm/5VN+FmNan5
	 qCymxFn/XAdbntaUmENOGZnwUFS22cxFntd6J2mpRWMQ/i2O2SEuiM37O90Te6u2Gst1E
	 zuAWnwd+DIYOrMvjE94cmdUtPJbw8ztBMsliJnifA2e9azmmJBmfrwJGbTB2G+HVe6FIs
	 ML7cR7Q/B6Q1fFWPZwzsDUl5HyiBLsQJFaMcIcH1YFkbGBR4TZSqx47CNlcculzbFAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=czZZZR5T;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="w/gwyLFA";
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F43606A31F;
	Wed, 16 Dec 2026 05:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=czZZZR5T;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=w/gwyLFA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398126;
	bh=0wtGkHU+DuWQMH1b5OevVA+tY+B+NTecIHV5l1iTBhE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=czZZZR5TwVb+F4OCBrg3qVDmmGL0TOuHv4BPMA2+kwcGcUJjoA6kMQwlihPtdgUeb
	 SBitt6viDtG72Dki7dfQIMfjzxhjpuzfeXgDVIFugQoPIae268eJwF6UxYqVEkoyYi
	 EYFi3AUcIH6B+hZd5e29aGPhYc30D2OYl8FZE7eC+uvXBdf+mX+M3BZ6hvs5jfUSQF
	 s9fKjzGH7M7ZJu60QYBg+MK4YnH20poHz/iBAuPc5KaVvEtaBi+mnWbWChvbJK6nU+
	 j3n2B0UVJtaEnQpPS86rYOHi47JTLDTykdFYixnU1SErZMah4Y2kdR5y2lmWL9P2yF
	 J4g3Fpx81bHbA==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 6DD454A1A9; Wed, 16 Dec 2026 05:15:26 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398124;
	bh=0wtGkHU+DuWQMH1b5OevVA+tY+B+NTecIHV5l1iTBhE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=w/gwyLFA/HrMpSlsLfahGrLGKcbMZQ5FENVfyi9xFiM3Y2QVwdRGXRAIYcjrldRr2
	 4nMhQCGu9fNl9MrzXd8mhXoonwJqSywjnJEjnGVBQf5u0BjT1eL9iL99P8Sk8tf7yl
	 5r2GOwpgbyluAtE5wWSd5xwZVG0WmCt/scSWlAVaeo2wg9Dk9AGFbPpEqx6H+VvRi2
	 ujKQcbIcEOBoonTvOjHfjWmEvCqo5/ALtUea897pSpPTS/8wU2Y3o9PLIU+NaUJ5ZJ
	 7jaeMd1YcYl2M2f9JX4n1Cm6D0n8KWXYVtj6d7s5MTd9kE+NF3/PfQqhMSs0lUzU6r
	 VOwGVFLsaDnPQ==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 6817A4A194;
	Wed, 16 Dec 2026 05:15:24 +0000 (UTC)
Message-ID: <649726c9-3ce5-4f56-957b-69ce00dfb152@birger-koblitz.de>
Date: Wed, 16 Dec 2026 06:15:13 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu,
 Willem de Bruijn <willemb@google.com>
References: <20261208-fcs-v6-2-373023f21361@birger-koblitz.de>
 <179695390612.3148.6652174132471141004@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <179695390612.3148.6652174132471141004@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 2:51 am, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 9 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 3 · Low: 5
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] On AX88179/178A devices, the
>    cancel_work_sync(&priv->set_multicast) that the patch adds at the top…
> - [Medium] The patch moves the AX_MULFLTARY and AX_RX_CTL register writes
>    out of ndo_set_rx_mode and into a driver-private work item…
> - [Medium] rx_ctl_lock is documented as 'protect AX_RX_CTL' but only
>    protects the shadow ax179_data->rxctl.
> - [Medium] net: usb: ax88179: ax88179a_rx_checksum() trusts L2-errored
>    RXALL frames
> - [Low] The subject and body describe the change as AX88179A-only.
> - [Low] The new RX error accounting in ax88179a_rx_fixup() does not match
>    the commit message's claim that it 'count[s] dropped packets and those…
> - [Low] The new comment in ax88179a_set_features() says that setting
>    AX_RX_CTL_DROPCRCERR (0x0100) means 'Do not remove FCS from frame'…
> - [Low] ax88179a_set_features() stores the new DROPCRCERR state in
>    ax179_data->rxctl (WRITE_ONCE at line 795) before it writes AX_RX_CTL…
> - [Low] ax88179a_rx_fixup() decides per packet whether a 4-byte FCS is
>    present by reading the live dev->net->features (lines 1073, 1078-1079,…
> 
> --
> 
> net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
> 
> This patch adds NETIF_F_RXFCS and NETIF_F_RXALL support for the AX88179A,
> and accounts for a trailing FCS in the rx_fixup() length checks and
> trimming. It adds rx_ctl_lock for the rxctl shadow and moves the multicast
> filter and AX_RX_CTL writes from ax88179_write_cmd_async() into a deferred
> work item. It also counts dropped packets and packets with CRC errors.
> 
>> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
>> index 88dce368eacfe..bb101a96596d6 100644
>> --- a/drivers/net/usb/ax88179_178a.c
>> +++ b/drivers/net/usb/ax88179_178a.c
>> @@ -84,6 +84,7 @@ static int ax88179_suspend(struct usb_interface *intf, pm_message_t message)
>>   	u16 tmp16;
>>   	u8 tmp8;
>>   
>> +	cancel_work_sync(&priv->set_multicast);
>>   	ax88179_set_pm_mode(dev, true);
> 
> [Severity: High]
> Can this cancel_work_sync() deadlock against the new work item when
> runtime autosuspend is enabled? The ax88179_178a usb_driver sets
> .supports_autosuspend = 1.
> 
> On the suspend side:
> 
> rpm_suspend(udev)                /* udev is now RPM_SUSPENDING */
>    usb_runtime_suspend()
>      usb_suspend_both()
>        ax88179_suspend_wrapper()
>          ax88179_suspend()
>            cancel_work_sync(&priv->set_multicast)  /* waits for worker */
> 
> On the worker side, in_pm is still false, because
> ax88179_set_pm_mode(dev, true) only runs after the cancel:
> 
> ax88179_deferred_multicast_write()
>    ax88179_write_u16()
>      __ax88179_write_cmd()
>        usbnet_write_cmd()
>          usb_autopm_get_interface()
>            rpm_resume(intf)
>              rpm_resume(parent, 0)  /* waits for udev to leave SUSPENDING */
> 
> The interface has no runtime PM callbacks and is already suspended, so
> rpm_resume() can't take the shortcut. It sleeps until the parent's
> suspend finishes, while the parent's suspend is waiting for the worker.
> 
> Is this window reachable? ax88179_stop() does not cancel the work, and
> usbnet_stop() drops the open-time autopm reference. An rx-mode change that
> races ifdown (for example a multicast join, since __dev_set_rx_mode() only
> checks IFF_UP) can leave the worker running when autosuspend starts. The
> worker's second write can then block after the put from its first transfer
> has let the interface suspend.
> 
> usbnet_write_cmd() documents that it must not be used from suspend/resume
> context. Waiting from the suspend callback for a thread that is inside
> usbnet_write_cmd() looks like the cross-thread form of the same deadlock.
> The old usbnet_write_cmd_async() path took no autopm reference.
> 
This will be fixed by adding cancel_work_sync(&priv->set_multicast) to 
ax88179_stop() as suggested here and below, but also preventing autopm 
suspend kick in while the worker runs by the worker taking 
usb_autopm_get_interface()

>>   
>>   	usbnet_suspend(intf, message);
> 
> [ ... ]
> 
>> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
>> index 8b9fafb7139a4..61d393018e04c 100644
>> --- a/drivers/net/usb/ax88179_lib.c
>> +++ b/drivers/net/usb/ax88179_lib.c
> 
> [ ... ]
> 
>> @@ -347,6 +329,21 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
>>   	return ret;
>>   }
>>   
>> +void ax88179_deferred_multicast_write(struct work_struct *param)
>> +{
>> +	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
>> +	struct usbnet *dev = data->dev;
>> +	u8 m_filter[AX_MCAST_FLTSIZE];
>> +
>> +	spin_lock(&data->rx_ctl_lock);
>> +	memcpy(m_filter, dev->data, AX_MCAST_FLTSIZE);
>> +	spin_unlock(&data->rx_ctl_lock);
>> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
>> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
>> +
>> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));
> 
> [Severity: Medium]
> In ax88179_lib.h, rx_ctl_lock is documented as "protect AX_RX_CTL", but it
> only covers the rxctl shadow. Can the AX_RX_CTL hardware writes from
> different contexts land out of order?
> 
The comment will be changed to state it protects the shadow.

> This worker reads data->rxctl after a sleeping AX_MULFLTARY transfer and
> writes it to the register outside the lock. There are three other writers:
> 
> - ax88179a_set_features() writes the register after spin_unlock().
> - ax88179a_mac_link_up() writes READ_ONCE(ax179_data->rxctl) while
>    holding only medium_status_mutex.
> - ax88179a_reset() also writes after unlocking.
> 
> For example:
> 
> worker                              ax88179a_set_features() (RTNL)
> reads rxctl = A (no DROPCRCERR)
>                                      shadow = A | DROPCRCERR
>                                      AX_RX_CTL = A | DROPCRCERR
> AX_RX_CTL = A
> 
> After this, the hardware strips the FCS while net->features says RXFCS or
> RXALL is on. ax88179a_rx_fixup() uses fcs_trailer = 4. With RXALL alone,
> every frame loses 4 bytes of real payload. With RXFCS, the last 4 data
> bytes are reported as the FCS. Nothing rewrites the register until the
> next rx-mode, features or link change.
> 
> Can ax88179a_set_features() also write AX_RX_CTL_START in the middle of
> the AX_RX_CTL_STOP reconfiguration window in ax88179a_mac_link_up()?
> 
This will be fixed by taking RTNL-lock in the deferred work and 
mac_link_up(). RTNL is already held in ax88179a_set_features() and 
during reset().

>> +}
>> +
>>   void ax88179_set_multicast(struct net_device *net)
>>   {
>>   	struct usbnet *dev = netdev_priv(net);
> 
> [ ... ]
> 
>> @@ -389,16 +386,15 @@ void ax88179_set_multicast(struct net_device *net)
>>   			*(m_filter + (crc_bits >> 3)) |= (1 << (crc_bits & 7));
>>   		}
>>   
>> -		ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_MULFLTARY,
>> -					AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE,
>> -					m_filter);
>> -
>>   		rxctl |= AX_RX_CTL_AM;
>>   	}
>>   
>>   	WRITE_ONCE(data->rxctl, rxctl);
>> -	ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL,
>> -				2, 2, &data->rxctl);
>> +
>> +	spin_unlock_bh(&data->rx_ctl_lock);
>> +
>> +	/* defer register writes to a sleepable context */
>> +	schedule_work(&data->set_multicast);
> 
> [Severity: Medium]
> Is this work item stopped on every path that needs it?
> 
> ax88179_suspend() gained a cancel_work_sync(). ax88179a_suspend(), the
> suspend callback for the AX88179A, AX88772D and AX88279, did not:
> 
> ax88179a_suspend() {
> 	...
> 	priv = dev->driver_priv;
> 	ax88179_set_pm_mode(dev, true);
> 	...
> }
> 
> In the same way, ax88179a_stop() cancels the work but the legacy
> ax88179_stop() does not.
Fixed by adding the cancel work to ax88179a_stop().

> 
> Where a cancel does exist, can the work be requeued right after it? This
> schedule_work() is unconditional. __dev_set_rx_mode() only checks IFF_UP
> and netif_device_present(). IFF_UP is cleared only after ndo_stop
> returns, and usbnet_suspend() calls netif_device_attach() again.
> 
> The work runs on system_percpu_wq, which is not freezable, and in_pm is
> read without synchronization. So it looks like
> ax88179_deferred_multicast_write() can:
> 
> - call usbnet_write_cmd() after ax88179a_suspend() has returned and
>    can_submit is 0. This logs "Failed to write reg index" and loses the
>    update.
> - during resume with in_pm set, write the cached rxctl with
>    AX_RX_CTL_START between the AX_RX_CTL = 0 write in ax88179a_reset() and
>    its final AX_RX_CTL write. That enables RX while the bulk-in and DMA
>    registers are still being set up.
> - after ax88179a_stop() has written AX_RX_CTL = 0, set START again if the
>    work was requeued after the cancel.
> 
> The unbind paths cancel before kfree(), so teardown itself looks fine.
> 
This is not an issue since after the resume, a link up will occur, so 
even if directly after the resume the rxctl is incorrect, it will be 
corrected when the link becomes available and this actually matters.

>>   }
>>   
>>   int ax88179_set_features(struct net_device *net, netdev_features_t features)
> 
> [ ... ]
> 
>> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
>> index 7192674690749..1541a841999c3 100644
>> --- a/drivers/net/usb/ax88179a_devices.c
>> +++ b/drivers/net/usb/ax88179a_devices.c
> 
> [ ... ]
> 
>> @@ -780,6 +782,27 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
>>   		if (ret < 0)
>>   			return ret;
>>   	}
>> +
>> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
>> +		u16 rxctl;
>> +
>> +		spin_lock(&ax179_data->rx_ctl_lock);
>> +		rxctl = READ_ONCE(ax179_data->rxctl);
>> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
>> +			rxctl |= AX_RX_CTL_DROPCRCERR; /* Do not remove FCS from frame */
> 
> [Severity: Low]
> Is this comment right about AX_RX_CTL_DROPCRCERR? The macro name says
> "drop CRC error". The legacy ax88179_reset() sets this bit, and
> ax88179_rx_fixup() never strips an FCS.
> 
> If the comment is right: AX88279 always has DROPCRCERR set, in both
> ax88179a_reset() and ax88179_set_multicast(). Bind only advertises
> RXFCS/RXALL for AX88179A, so fcs_trailer stays 0 on AX88279 and its frames
> would carry an unstripped 4-byte FCS.
> 
> If the macro name is right: enabling NETIF_F_RXALL tells the MAC to drop
> frames with CRC errors. Stripping fcs_trailer in ax88179a_rx_fixup() would
> then cut 4 bytes of real payload.
> 
> Could the comment or the macro name be made consistent?
The comment is right and the macro name is consistent with the source 
code provided by ASIX. It should not be changed as this would confuse 
readers of the code and documentation by ASIX.

> 
>> +		else
>> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
>> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
>> +		spin_unlock(&ax179_data->rx_ctl_lock);
>> +
>> +		if (!netif_running(net))
>> +			rxctl &= ~AX_RX_CTL_START;
>> +		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
>> +
>> +		if (ret < 0)
>> +			return ret;
> 
> [Severity: Low]
> If ax88179_write_u16() fails here, the error goes back to
> __netdev_update_features(), which keeps the old dev->features. The rxctl
> shadow was already updated by WRITE_ONCE() above and is not rolled back.
> 
> Will later writers then apply the rejected mode to the hardware?
> ax88179_deferred_multicast_write() writes the shadow on the next rx-mode
> change, and ax88179a_mac_link_up() writes it on every link-up. Meanwhile
> ax88179a_rx_fixup() follows the old dev->features.
> 
> A failed enable leaves 4 extra bytes on every frame. A failed disable
> with RXALL only cuts 4 bytes of payload from every frame.
> 
If a writes fail, the device is in serious troube and will need to be 
power-cycled anyway.

>> +	}
>> +
>>   	return 0;
>>   }
> 
> [ ... ]
> 
>> @@ -894,6 +920,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
>>   	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
>>   				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
>>   
>> +	if (ax179_data->chip_version == AX_VERSION_AX88179A)
>> +		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
> 
> [Severity: Low]
> Earlier in ax88179a_bind(), is_ax88772d is only set inside the
> chip_version == AX_VERSION_AX88179A branch. Doesn't this also expose
> RXFCS and RXALL on AX88772D devices? The subject and commit message only
> mention AX88179A. Was AX88772D intended and tested?
> 
> There is also a related change the commit message does not mention.
> ax88179_set_multicast() is shared with the legacy AX88179/178A driver, and
> the deferred work now writes AX_MULFLTARY on every rx-mode change, not
> only in the AX_RX_CTL_AM case. Could the commit message mention this?
> 
The reader is aware that the AX88772D has the same MAC as the 
AX_VERSION_AX88179A, merely only a 100Mbit PHY instead of the 1GBit PHY, 
so this does not need to be mentioned additionally.


>> +
>>   	netif_set_tso_max_size(dev->net, 16384);
> 
> [ ... ]
> 
>> @@ -1039,9 +1070,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   	pkt_end = 0;
>>   	while (pkt_cnt--) {
>>   		u64 pkt_desc = get_unaligned_le64(pkt_desc_ptr);
>> +		netdev_features_t features = dev->net->features;
>>   		u32 pkt_len_plus_padd;
>> +		u32 fcs_trailer = 0;
>>   		u32 pkt_len;
>>   
>> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
>> +			fcs_trailer = ETH_FCS_LEN;
>> +
> 
> [ ... ]
> 
>> @@ -1050,10 +1086,20 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
>>   			goto err;
>>   
>> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
>> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
>> +		if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
>> +			dev->net->stats.rx_crc_errors++;
>> +			dev->net->stats.rx_errors++;
>> +		}
>> +
>> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
>> +		     !(features & NETIF_F_RXALL)) ||
>> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
>> +		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
>>   			skb_pull(skb, pkt_len_plus_padd);
>>   
>> +			if (pkt_desc & AX179A_RX_PD_DROP)
>> +				dev->net->stats.rx_dropped++;
>> +
> 
> [Severity: Medium]
> With NETIF_F_RXALL set, frames whose descriptor has AX179A_RX_PD_DROP
> set or AX179A_RX_PD_RX_OK clear now get past this check. Further down,
> ax88179a_rx_fixup() still calls ax88179a_rx_checksum() for them
> whenever rx_checksum is set, and ax88179a_bind() enables NETIF_F_RXCSUM
> by default.
> 
> ax88179a_rx_checksum() has no positive "checksum verified" bit to look
> at. It sets CHECKSUM_UNNECESSARY when the L4 type is TCP or UDP and
> neither AX179A_RX_PD_L3_ERR nor AX179A_RX_PD_L4_ERR is set. Does the
> AX88179A still compute and report the L3/L4 error bits for frames that
> failed at L2? If the MAC skips or aborts checksum validation on a bad
> frame, the error bits stay clear and the frame is marked
> CHECKSUM_UNNECESSARY.
> 
> Packet sockets are not the only consumers of these frames.
> usbnet_skb_return() hands them to the regular receive path, so a
> corrupted TCP or UDP segment would skip software checksum verification
> and be accepted by a socket. Before this patch, the descriptor check
> discarded these frames unconditionally, so ax88179a_rx_checksum() only
> ever saw good L2 frames.
> 
> Other RXALL drivers withhold CHECKSUM_UNNECESSARY for errored frames.
> For example, sfc does not set EFX_RX_PKT_CSUMMED on CRC errors or when
> pkt_ok is clear. Would it make sense to call ax88179a_rx_checksum()
> only when RX_OK is set and DROP is clear? The other frames would then
> stay CHECKSUM_NONE, and the stack would verify them in software.
> 
It is not clear what RX_OK actually means for all kinds of error frames 
on this hardware. The behaviour is sane.

> [Severity: Low]
> The commit message says this counts packets "with incorrect FCS". The
> AX88179A descriptor only has AX179A_RX_PD_RX_OK and AX179A_RX_PD_DROP. It
> has no CRC-specific bit like the legacy AX_RXHDR_CRC_ERR. Doesn't this
> report every frame with RX_OK clear as a CRC error, whatever the cause?
> 
> A descriptor with DROP set and RX_OK clear is counted in rx_crc_errors,
> rx_errors and rx_dropped. Frames rejected only by the length checks are
> not counted anywhere.
> 
> With NETIF_F_RXALL set, frames with DROP set are passed up as complete
> frames. Is that safe if DROP marks entries the MAC did not fully store?
> 
>>   			/* Next RX Packet Descriptor */
>>   			pkt_desc_ptr++;
>>   			continue;
>> @@ -1063,6 +1109,9 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   		if (!ax_skb)
>>   			goto err;
>>   
>> +		if (!(features & NETIF_F_RXFCS))
>> +			pkt_len -= fcs_trailer;
>> +
> 
See the previous comment, the meaning of AX179A_RX_PD_RX_OK for 
particular errors is not clear due to lack of documentation. The 
behaviour is sane in the light of this uncertainty.

> [Severity: Low]
> ax88179a_rx_fixup() decides for each packet whether an FCS is present by
> reading the live dev->net->features. The descriptor has no bit that says
> so.
> 
> ax88179a_set_features() rewrites AX_RX_CTL while bulk-in URBs (up to
> rx_urb_size, 48 KiB each) are still queued. Also, dev->features is only
> updated after ndo_set_features returns. How are frames that are in flight
> during the switch handled?
> 
> - enabling RXALL only: earlier frames that have no FCS lose 4 payload
>    bytes
> - disabling RXALL: frames the hardware has already stripped lose 4 more
>    bytes until dev->features is cleared
> - enabling RXFCS: earlier frames report their last 4 data bytes as the
>    FCS
> 
>>   		skb_put(ax_skb, pkt_len);
>>   		memcpy(ax_skb->data, skb->data + (ax179_data->ip_align ? AX179A_RX_HW_PAD : 0),
>>   		       pkt_len);
> 
> [ ... ]
> 
Setting rx-fcs or rx-all is a debugging feature and not meant for 
productive work, the user will look at packets at that time and will see 
any discrepancies, which however do not prevent the device sending and 
receiving traffic.

