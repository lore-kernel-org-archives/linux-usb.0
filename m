Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716171;
	b=CfAx25P9vHmdj+HtOhfrYLv2aEZeAluOf104it1W0sSGII8NRHejb/999h/JBr/sb6d6
	 tEasmWcy4qsh0YXoYwlYolq3+p1TuwVc70PRLGRFPe/sEadX40iD5q+PP8anvZ/AstACd
	 EXWOgCI5pkc03iEav4iKg1gHfBFjF4PE32kj0aOIlFStEQVEcUTgtxHB6Y71iyRSJBrMl
	 poB0fOdR1hsk6ZT+O40mDNVvEQFT2uZbaWgVp4q4EE4oSFy+E+uD0z7tiomqEPve/XziQ
	 57e9WMOKxzmC0B+5KpclwYdx2sqOCQqXaRrv5tpnGVILdebtkiWSRi9Vz/ZpkC2tVtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716171;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mt1WjvW1k9Hydi28+vykQbrOX/Rm3RUMCM9AxbYInRU=;
	b=5G1aBGPZpwHMmf7iYYzxz7LlPsYRNCgdJF1yP2kgv7B9xb2fq9EtjUzsbZgTsb4dFm4z
	 tQKFQyKkz3VdjHoLujq0bGONjG2GWpo6dGiltLqFMoNP4B5e43+HLMn+EuSVDyzB5HBzg
	 DflUiWmnjm1m0JgIsom0/i1s9kESBEmuzz1VMz2qEL7PYGS6qeiIjWCjBuL8hxl8AaecK
	 4Pzm/2tJayzcesRPHI9SWPVv4lgSJI9B8224am+nV3QawpkPzVjXJDpGfhX/Id37n0qW1
	 jScvzNmpwiZYVi/6+q8OlJ6PM0xUbVbzjMsu+RIMU69ugm3UraTVCNsuZnFlElJcXyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="UUjRE/2s";
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rp4GSPL+;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866B6606A688
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 07:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 866B6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=UUjRE/2s;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=rp4GSPL+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716163;
	bh=khqgGHZVLaguUUKOTmXRD0uMBiCdKxgXDSqehJYHLdg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UUjRE/2sUL3JzZas3CaQDBq722MGCIJpJ+kEHF8K9zaltv4WPIMQ40ceJEBscllhm
	 tIFljyN6Pu6sItMdNhJWjsBScIVNOvIQzpdRyiXGNyRj8qX7ymcUBuWorKDqZOUrC/
	 Zoxd1NSNIJBB+D+BNL5mdoYWdSIHqRCbTTxb8MZmTWcIeoSAHClX+CEwWcEpXph5Dc
	 IppCi4jvc14zZocSCkZvCDA3aX9f4E4mrIH3q2AvaG0QZeQ20lyBLD72h7qgIeOk2x
	 /fK9QCfZdCnWI7HQoq02ze8KStkUmVAJzqM3c4Pw20WD7+reogc8L6zuijyauJfn2n
	 gBW1Z5HUxY47Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 96FFA4A2E8; Tue,  8 Dec 2026 07:49:23 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716162;
	bh=khqgGHZVLaguUUKOTmXRD0uMBiCdKxgXDSqehJYHLdg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rp4GSPL+NCGuc2Sds1xmLRRvWHAXoHT3XpIXRf5EEYl03TQmgGlV0zOLeHaKem+kR
	 BQSJhabhTiNQw4nSBeti7S3MLZPaaiXQGSSCABTyPC9TvM5syxz3x6+DB0w4P9BuU5
	 gaPbrdhD585UZ11XALS6U4pXvboYCKdRTxi83etyGvCGTQ1o4JD8lnPz2LYrLXyyFF
	 2CfhLXagyyNdz0+U5VK0bcVr/g/n+PhMr80imc0CLgSHl9UIBWrJiLrvHcrVtgCeCO
	 YcFtlDXd6rETgE0C5A5jleA24rRxabsp4t2hMUJeufEUO3zOpw5aqcRmKxoMjgua68
	 Wny8O+jADwWJA==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id BF5CF4A2CA;
	Tue,  8 Dec 2026 07:49:22 +0000 (UTC)
Message-ID: <2fecba1d-d0ab-47b7-9991-0845668488c5@birger-koblitz.de>
Date: Tue, 8 Dec 2026 08:49:13 +0100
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
Subject: Re: [PATCH net-next v5 2/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org
References: <20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de>
 <20261206-fcs-v5-2-b84878a684f2@birger-koblitz.de>
 <sashiko-outbox-253987@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253987@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 07/12/2026 1:08 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 18 potential
> issues to consider:
> - [High] net: usb: ax88179: uninitialized fields in ax88179a_bind()
> - [High] net: usb: ax88179: UAF in ax88179a_unbind() from uncancelled
>    work
> - [High] net: usb: ax88179: ax88179_bind() removes medium_status_mutex
>    init
> - [High] net: usb: ax88179: spin_lock() on rx_ctl_lock deadlocks with
>    softirq
> - [Medium] net: usb: ax88179: unlocked dev->data read in deferred
>    multicast work
> - [Medium] net: usb: ax88179: unserialized hardware AX_RX_CTL USB writes
> - [Medium] net: usb: ax88179: stale net->features clobbers
>    AX_RX_CTL_DROPCRCERR
> - [Medium] net: usb: ax88179: stop/suspend skip cancel_work_sync() on
>    set_multicast
> - [Medium] net: usb: ax88179: set_multicast() reverts DROPCRCERR from
>    stale features
> - [Medium] net: usb: ax88179: unlocked m_filter read and unserialized
>    AX_RX_CTL writes
> - [Medium] net: usb: ax88179: ax88179a_set_features() leaks rxctl
>    mutation on USB error
> - [Medium] net: usb: ax88179: set_multicast work not cancelled on stop
>    or USB suspend
> - [Medium] net: usb: ax88179: live RXFCS/RXALL toggle races with
>    ax88179a_rx_fixup()
> - [Medium] net: usb: ax88179: incomplete RX error and drop stats in
>    ax88179a_rx_fixup()
> - [Medium] net: usb: ax88179: ax88179a_rx_checksum() trusts L2-errored
>    RXALL frames
> - [Low] net: usb: ax88179: ax88179_write_cmd_async() is unused dead code
> - [Low] net: usb: ax88179: ax88179a_set_features() writes
>    AX_RX_CTL_START while down
> - [Low] net: usb: ax88179: dead ax88179_write_cmd_async() and incomplete
>    changelog
> --
> 
> commit dcfad38f810e6b1a5ed8a36e728a8c701b213561
> Author: Birger Koblitz <mail@birger-koblitz.de>
> 
>> net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
>>
>> Add NETIF_F_RXFCS and NETIF_F_RXALL features for
>> the AX88179A and take a trailing FCS into account for MTU
>> verification when checking packet length in rx_fixup().
>>
>> In order to update AX_RX_CTL via ax88179_data->rxctl,
>> writes to rxctl are protected by rx_ctl_lock.
>>
>> Count dropped packets and those with incorrect FCS.
>>
>> Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
>> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> 
> [Severity: Low]
> The commit message does not mention converting ax88179_set_multicast() from
> async USB writes to a deferred workqueue or the changes in ax88179_178a.c.
> 
> Also, removing the last two callers of ax88179_write_cmd_async() leaves it
> unused in ax88179_lib.c and ax88179_lib.h.
> 
> Finally, setting AX_RX_CTL_DROPCRCERR when only NETIF_F_RXALL is enabled
> (and over-allocating ax_skb by ETH_FCS_LEN before subtracting fcs_trailer in
> ax88179a_rx_fixup()) is unexplained and conflicts with commit "net: usb:
> ax88179: Make receiving FCS on AX88179A configurable", which notes that
> AX_RX_CTL_DROPCRCERR has no influence on dropping corrupt frames in the
> adapter.
> 
Commit message adapted to include this statement.

>> diff --git a/drivers/net/usb/ax88179_178a.c b/drivers/net/usb/ax88179_178a.c
>> index 88dce368eacfe..520cb3c107028 100644
>> --- a/drivers/net/usb/ax88179_178a.c
>> +++ b/drivers/net/usb/ax88179_178a.c
>> @@ -683,7 +683,9 @@ static int ax88179_bind(struct usbnet *dev, struct usb_interface *intf)
>>   		return -ENOMEM;
>>   
>>   	dev->driver_priv = ax179_data;
>> -	mutex_init(&ax179_data->medium_status_mutex);
>> +	ax179_data->dev = dev;
>> +	spin_lock_init(&ax179_data->rx_ctl_lock);
>> +	INIT_WORK(&ax179_data->set_multicast, ax88179_deferred_multicast_write);
> 
> [Severity: High]
> Does removing mutex_init(&ax179_data->medium_status_mutex) leave
> medium_status_mutex uninitialized on legacy AX88179 and AX88178A devices?
> 
> ax88179_netdev_ops still registers ax88179_change_mtu(), which locks
> data->medium_status_mutex on every MTU change.  Locking a zero-filled mutex
> triggers CONFIG_DEBUG_MUTEXES and lockdep errors and causes a NULL pointer
> dereference on contention.
> 
This was an oversight, will be fixed.

>> @@ -738,6 +740,8 @@ static void ax88179_unbind(struct usbnet *dev, struct usb_interface *intf)
>>   	struct ax88179_data *ax179_data = dev->driver_priv;
>>   	u16 tmp16;
>>   
>> +	cancel_work_sync(&ax179_data->set_multicast);
>> +
> 
> [Severity: High]
> Is cancel_work_sync(&ax179_data->set_multicast) missing from
> ax88179a_unbind()?
> 
> CPU0                              CPU1
> ax88179_set_multicast()
>    schedule_work(&data->set_multicast)
>                                    usbnet_disconnect()
>                                      unregister_netdev(net)
>                                      ax88179a_unbind()
>                                        kfree(ax179_data)
>                                      free_netdev(net)
> ax88179_deferred_multicast_write()
>    dev = data->dev;  <-- use-after-free
> 
> Unplugging an AX88179A, AX88772D, or AX88279 adapter while set_multicast is
> queued or running causes a use-after-free of ax179_data and dev.
> 
Cancel work will be added.


>> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
>> index b57d5be56ecec..d2a55f7d6f536 100644
>> --- a/drivers/net/usb/ax88179_lib.c
>> +++ b/drivers/net/usb/ax88179_lib.c
>> @@ -347,6 +347,20 @@ int ax88179_set_eeprom(struct net_device *net, struct ethtool_eeprom *eeprom, u8
>>   	return ret;
>>   }
>>   
>> +void ax88179_deferred_multicast_write(struct work_struct *param)
>> +{
>> +	struct ax88179_data *data = container_of(param, struct ax88179_data, set_multicast);
>> +	struct usbnet *dev = data->dev;
>> +	u8 *m_filter;
>> +
>> +	m_filter = ((u8 *)dev->data);
>> +
>> +	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_MULFLTARY,
>> +			  AX_MCAST_FLTSIZE, AX_MCAST_FLTSIZE, m_filter);
> 
> [Severity: Medium]
> Can reading dev->data here without holding rx_ctl_lock race with
> ax88179_set_multicast() zeroing and updating m_filter?
> 
Locking will be added.


> Snapshotting the 8-byte filter into a local buffer under rx_ctl_lock avoids
> passing a torn multicast hash table to AX_MULFLTARY.
> 
> This also issues a blocking AX_MULFLTARY USB write on every rx-mode update
> even when IFF_PROMISC, IFF_ALLMULTI, or an empty multicast list did not
> update m_filter.
> 
>> +	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(data->rxctl));
> 
> [Severity: Medium]
> Can concurrent USB writes to AX_RX_CTL execute out of order and leave
> hardware out of sync with ax179_data->rxctl?
> 
> CPU0 (kworker)                    CPU1
> ax88179_deferred_multicast_write()
>    val = READ_ONCE(data->rxctl)
>                                    ax88179a_set_features()
>                                      WRITE_ONCE(ax179_data->rxctl, new)
>                                      ax88179_write_u16(..., AX_RX_CTL, new)
>    ax88179_write_u16(..., AX_RX_CTL, val)  <-- overwrites newer AX_RX_CTL
> 
> Because rx_ctl_lock is released before the blocking USB writes in
> ax88179_deferred_multicast_write(), ax88179a_set_features(), and
> ax88179a_reset(), an older snapshot can overwrite hardware AX_RX_CTL or
> re-enable AX_RX_CTL_START while ax88179a_mac_link_up() has RX stopped.
> Serializing hardware AX_RX_CTL writes with a mutex would keep them ordered.
> 
Checking of netif_running() will be added in ax88179a_set_features() in 
order to prevent enabling AX_RX_CTL_START. However setting multicast or 
rx-fcs are user-triggered functionality and if this is not serialized by 
the user in user-space then it should be suspected that this will not work.
The programming pattern around RX_CTL is actually identical to the use 
of RFE_CTL in the lan78xx driver. Read modify writes are also racing 
between set_multicast, reset() and set_features() there in the sense of 
the AI, however it is clearly an acceptable risk. The deferred work also 
is not cancelled on stop() or suspend().

>> +}
> 
> [Severity: Medium]
> Can ax88179_deferred_multicast_write() run after interface stop or during
> USB suspend?
> 
> None of ax88179_stop(), ax88179a_stop(), ax88179_suspend(), or
> ax88179a_suspend() calls cancel_work_sync(&data->set_multicast).  A queued
> worker can write AX_RX_CTL_START back to hardware after stop clears
> AX_RX_CTL and powers off the PHY, or issue usbnet_write_cmd_nopm() while
> in_pm is set during suspend.
> 
Fixed by adding cancel_work before all functions disabling AX_RX_CTL_START.


>>   void ax88179_set_multicast(struct net_device *net)
>>   {
>>   	struct usbnet *dev = netdev_priv(net);
>> @@ -356,6 +370,7 @@ void ax88179_set_multicast(struct net_device *net)
>>   
>>   	data = dev->driver_priv;
>>   
>> +	spin_lock(&data->rx_ctl_lock);
>>   	if (data->chip_version >= AX_VERSION_AX88179A) {
>>   		rxctl = READ_ONCE(data->rxctl);
>>   		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
> 
> [Severity: Medium]
> Can clearing AX_RX_CTL_DROPCRCERR here and recomputing it from
> net->features clobber an in-progress ax88179a_set_features() toggle?
> 
> __netdev_update_features() calls ndo_set_features() before updating
> dev->features, while ax88179_set_multicast() runs without rtnl_lock (and
> ax88179a_reset() runs from ax88179a_resume() before rtnl_lock).  Re-deriving
> the bit from stale net->features reverts AX_RX_CTL_DROPCRCERR in hardware
> while dev->features moves to the new state, causing ax88179a_rx_fixup() to
> truncate 4 bytes of payload or pass 4 trailing FCS bytes as payload.
> 
This is a duplicate of the issue found on the previous patch. Solved by 
not changing AX_RX_CTL_DROPCRCERR in set_multicast based on features.

> [Severity: Medium]
> Does an unsynchronized multicast update via __dev_mc_add() revert
> AX_RX_CTL_DROPCRCERR when toggling RXFCS or RXALL?
> 
> CPU0                              CPU1
> __netdev_update_features()
>    ax88179a_set_features(new)
>      WRITE_ONCE(rxctl, new_bit)
>      ax88179_write_u16(...)
>                                    __dev_mc_add()
>                                      ax88179_set_multicast()
>                                        rxctl &= ~AX_RX_CTL_DROPCRCERR
>                                        if (net->features & ...) /* old */
>                                        WRITE_ONCE(rxctl, old_bit)
>                                        schedule_work(&set_multicast)
>    dev->features = new
>                                    ax88179_deferred_multicast_write()
>                                      ax88179_write_u16(..., old_bit)
>                                        <-- hardware disagrees with features
> 
> Leaving AX_RX_CTL_DROPCRCERR untouched in ax88179_set_multicast() (only
> updating it from ax88179a_set_features() and ax88179a_reset()) would avoid
> overwriting an uncommitted feature change.
> 
>> @@ -390,16 +405,15 @@ void ax88179_set_multicast(struct net_device *net)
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
>> +	spin_unlock(&data->rx_ctl_lock);
>> +
>> +	/* defer register writes to a sleepable context */
>> +	schedule_work(&data->set_multicast);
>>   }
> 
> [Severity: Low]
> With these two calls removed, ax88179_write_cmd_async() has no remaining
> callers anywhere in the tree.  Should it be removed from ax88179_lib.c and
> ax88179_lib.h?
> 
ax88179_write_cmd_async() will be removed.


> [Severity: Medium]
> Should set_multicast also be cancelled on interface stop and USB suspend?
> 
> Neither ax88179_stop(), ax88179a_stop(), ax88179_suspend(), nor
> ax88179a_suspend() cancels data->set_multicast, allowing a pending work
> item to write AX_RX_CTL_START to a stopped or suspending device.  In
> addition, ax88179a_stop() clears hardware AX_RX_CTL without clearing
> AX_RX_CTL_START in ax179_data->rxctl, so toggling RXFCS or RXALL while down
> writes AX_RX_CTL_START back to hardware.
> 
Duplicate of above: Fixed by adding cancel_work before all functions 
disabling AX_RX_CTL_START.

> [Severity: Medium]
> Does modifying m_filter under rx_ctl_lock here still race with
> ax88179_deferred_multicast_write()?
> 
> ax88179_deferred_multicast_write() passes m_filter directly to
> __usbnet_write_cmd() -> kmemdup() without taking rx_ctl_lock, so a
> concurrent memset(m_filter, 0, AX_MCAST_FLTSIZE) here can tear the hash
> filter written to AX_MULFLTARY.  Likewise, releasing rx_ctl_lock before
> writing AX_RX_CTL lets a preempted worker overwrite a newer AX_RX_CTL
> update from ax88179a_set_features() or ax88179a_mac_link_up().
> 
Fixed by locking the read of m_filter.

> [ ... ]
> 
>> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
>> index 7192674690749..72be6fb7b817c 100644
>> --- a/drivers/net/usb/ax88179a_devices.c
>> +++ b/drivers/net/usb/ax88179a_devices.c
>> @@ -780,6 +782,25 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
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
>> +			rxctl |= AX_RX_CTL_DROPCRCERR;
>> +		else
>> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
>> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
>> +		spin_unlock(&ax179_data->rx_ctl_lock);
>> +		ret = ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2,
>> +					READ_ONCE(ax179_data->rxctl));
>> +
>> +		if (ret < 0)
>> +			return ret;
>> +	}
>> +
>>   	return 0;
>>   }
> 
> [Severity: High]
> Can taking rx_ctl_lock with plain spin_lock() here and in ax88179a_reset()
> deadlock against ax88179_set_multicast() in softirq context?
> 
> ax88179a_set_features()
>    spin_lock(&ax179_data->rx_ctl_lock)
>    <softirq>
>      igmp6_group_added()
>        dev_mc_add()
>          __dev_set_rx_mode()
>            ax88179_set_multicast()
>              spin_lock(&data->rx_ctl_lock)  <-- spins forever
> 
> .ndo_set_rx_mode runs under netif_addr_lock_bh() and can be entered from
> softirq, so process-context callers need spin_lock_bh().
> 
Fixed by using spin_lock_bh() as suggested.

> [Severity: Medium]
> Does a failed ax88179_write_u16() here leave ax179_data->rxctl out of sync
> with dev->features?
> 
> When ax88179_write_u16() returns a negative error (such as -ENOMEM from
> kmemdup() in __usbnet_write_cmd()), __netdev_update_features() leaves
> dev->features unchanged, but ax179_data->rxctl keeps the mutated
> AX_RX_CTL_DROPCRCERR bit.  The next ax88179a_mac_link_up() then writes that
> stale rxctl to hardware, desynchronizing FCS stripping from dev->features.
> 
If a USB write fails, then the device is in an uncontrolled state and 
needs to be power-cycled, anyway.

> [Severity: Low]
> Should this skip writing AX_RX_CTL when !netif_running(net)?
> 
> ax88179a_stop() clears hardware AX_RX_CTL to 0 without clearing
> AX_RX_CTL_START in ax179_data->rxctl, so toggling NETIF_F_RXFCS or
> NETIF_F_RXALL on a down interface writes AX_RX_CTL_START back to hardware
> while the interface is stopped and the PHY is powered off.
> 
No.

> [Severity: Medium]
> Can toggling NETIF_F_RXFCS or NETIF_F_RXALL live while bulk-in URBs are in
> flight corrupt frames in ax88179a_rx_fixup()?
> 
> ax88179a_set_features() changes AX_RX_CTL_DROPCRCERR in hardware before
> __netdev_update_features() updates dev->features, and ax88179a_rx_fixup()
> reads dev->net->features (without READ_ONCE()) to decide whether a 4-byte
> FCS is present.  In-flight frames captured across the switch either lose 4
> bytes of valid payload via pkt_len -= fcs_trailer or deliver 4 trailing FCS
> bytes as payload.
> 
Yes, but it is better that a few frames have an extra FCS or the other 
way round, than to drop all packets in flight. Changing FCS is done in 
debugging setting by a user and the user will expect that behaviour. 
This issue has been raised before by the AI and it does not appear to 
take my answsers into account.

> [ ... ]
> 
>> @@ -894,6 +915,9 @@ static int ax88179a_bind(struct usbnet *dev, struct usb_interface *intf)
>>   	dev->net->vlan_features = NETIF_F_SG | NETIF_F_IP_CSUM |
>>   				  NETIF_F_IPV6_CSUM | NETIF_F_RXCSUM | NETIF_F_TSO;
>>   
>> +	if (ax179_data->chip_version == AX_VERSION_AX88179A)
>> +		dev->net->hw_features |= NETIF_F_RXFCS | NETIF_F_RXALL;
>> +
> 
> [Severity: High]
> Does ax88179a_bind() forget to initialize ax179_data->dev,
> ax179_data->rx_ctl_lock, and ax179_data->set_multicast?
> 
> They are only initialized in ax88179_bind().  On every AX88179A, AX88772D,
> and AX88279 device, locking the uninitialized rx_ctl_lock violates the
> spinlock initialization contract, schedule_work(&data->set_multicast) hits
> WARN_ON(!list_empty(&work->entry)) in __queue_work(), and
> ax88179_deferred_multicast_write() dereferences a NULL data->dev.
> 
Forgotten initializers for AX88179A/279 will be added.

> [ ... ]
> 
>> @@ -1050,10 +1079,19 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
>>   			goto err;
>>   
>> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
>> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
>> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
>> +		     !(features & NETIF_F_RXALL)) ||
>> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
>> +		    pkt_len < 2 + ETH_HLEN + fcs_trailer) {
>>   			skb_pull(skb, pkt_len_plus_padd);
>>   
>> +			if (pkt_desc & AX179A_RX_PD_DROP)
>> +				dev->net->stats.rx_dropped++;
>> +
>> +			if (!(pkt_desc & AX179A_RX_PD_RX_OK)) {
>> +				dev->net->stats.rx_crc_errors++;
>> +				dev->net->stats.rx_errors++;
>> +			}
>>   			/* Next RX Packet Descriptor */
>>   			pkt_desc_ptr++;
>>   			continue;
> 
> [Severity: Medium]
> Does nesting rx_crc_errors and rx_errors inside the discard block cause
> them to stop counting when NETIF_F_RXALL is enabled?
> 
> Valid-length frames with AX179A_RX_PD_RX_OK clear bypass this block under
> NETIF_F_RXALL, so neither rx_crc_errors nor rx_errors is incremented.
> 
> Also, frames with AX179A_RX_PD_RX_OK set and AX179A_RX_PD_DROP clear that
> fail the pkt_len bounds check enter this block and are dropped without
> incrementing any stat, and usbnet's rx_process() does not count them since
> ax88179a_rx_fixup() returns 1.
> 
> Finally, incrementing rx_crc_errors for every !AX179A_RX_PD_RX_OK frame
> assumes that bit only signals CRC failures.
> 
Error counting for AX179A_RX_PD_RX_OK moved out of if().

> [Severity: Medium]
> Can L2-errored frames admitted under NETIF_F_RXALL be falsely marked
> CHECKSUM_UNNECESSARY by ax88179a_rx_checksum()?
> 
> When NETIF_F_RXALL and NETIF_F_RXCSUM are both enabled, frames with
> AX179A_RX_PD_DROP set or AX179A_RX_PD_RX_OK clear now reach
> ax88179a_rx_checksum().  Because ax88179a_rx_checksum() sets
> CHECKSUM_UNNECESSARY from the L4 type and the absence of
> AX179A_RX_PD_L3_ERR and AX179A_RX_PD_L4_ERR without a positive
> checksum-verified bit, any L2-errored TCP or UDP frame for which the
> hardware skipped checksumming would bypass software checksum verification.
> 
> Gating ax88179a_rx_checksum() on (pkt_desc & AX179A_RX_PD_RX_OK) &&
> !(pkt_desc & AX179A_RX_PD_DROP) would leave errored frames as CHECKSUM_NONE
> for the stack to verify.
> 
Yes, but if the frame is anyway broken, then calculating a checksum will 
not help.

