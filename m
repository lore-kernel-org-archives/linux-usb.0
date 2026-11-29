Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795938005;
	b=o6+m8nOeae7SGCniO0w7gO/W6UZTD3W1jiksnn8/poZKfo9FZ3w99WqsEfV0BE9tBq87
	 uMcEm1IdECiXIrwLhoB0TKc7NK9m6yFjzOW6RMQyzCiZaj5mh3r/Gdrvy1yEdP2DZ944e
	 luTtvzBkoHuzkUTjnk+lPudhPhDqxRJsU/XaJQ3k4r7o3ZtJBnH/4mdHm0PqIF6/zS/GN
	 WUxDhtwIICOxiuI8lebJk0z++U2xRRLLL73xJFsTKGQ8KACsGGRT+MvVWW+ymteRCsXNg
	 F+PDmpM1tYWV87rZa9afJm7gyOBt3qvX/5WdMV35PjFMgGijdQQotzHKh5hnJI3XdJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795938005;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=th1CetbNvrGkR1OySD4RA61ZhzOEHhccX6iy8KhYP1c=;
	b=4UGMtwdAd0IH/KKgULhtN3nq2R5UPggJxwgSHL0U8mSijgWnxCRIoPuNd2zscsyifP9G
	 eMRkpqxn+vHudjHSQ9vT12MgQLd/jqFl7fiptxtyIVorVlVHesR5mLa3EirwNRbXeXyYE
	 PkfSbDCKoDpB0EFdMOnRk7i8+u8talkbwprRPKubeF4ay0lI5uySsGvv+WdagYOY9VnFD
	 Et/pALal0HUGQyBVJ5kz3Bv1ymPZw2Dgs8v/uv7JUAddOFiUIrZ3KhNbCE3pnrsKDxtyE
	 gPf7iZYoFfrApUVb8dHomoljZ9s05i6c5tiwa4rrRGHT6hCvYr3NASEjteMbHwqCThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=pngh4BQO;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=LVgg86pc;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD42D606A31C;
	Sun, 29 Nov 2026 07:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD42D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=pngh4BQO;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=LVgg86pc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938003;
	bh=ipJmoJ0FypNFYck35Sh4NS2arCfqyRuLxj7o0v0Ffd8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=pngh4BQOUAz5sYs/SVmrzRwnivUze85LgT5u+5Kb+IA5tBPKuGnCPmGm9YtcqVs93
	 nqWggyk7kszISZy0ItPWlsNxmwW+L96f3ecbVkbzM2qEOc0KYAhOZZRiOH1rDkB6tR
	 TST2M84QfX//xehW5pcajeAFtVpwzyRAYX5VKvN5CsX2QYmyAFFzKarUWwCoY5xY/N
	 /VhPVsS6eYlqqZqLZUCWVeS310XdCrlJKKMv1i4nGwtubPKfaVD3MklPSGH3wADpJK
	 UGv46daVqo7wwdSdCVT6n94tGk1A/vBLp+q6AlunAavo89pGb4CYTPgJ29nbVjDX2Q
	 mnfAROo+V2p0Q==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id 0EF1C49B5A; Sun, 29 Nov 2026 07:40:03 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1795938000;
	bh=ipJmoJ0FypNFYck35Sh4NS2arCfqyRuLxj7o0v0Ffd8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LVgg86pcN//ACiGd4Uvb0GKPLuuE76TEikwx0va7H+5vxLb3z5z0OR7bYYA3CWAtB
	 jrtKtNGY1uK1xlV2qPuoieRJ2eesldPFpULvPbmEbgb9BLJSOi4clX4uLli57HdLSP
	 bageawmyccEi9eXjPHVvqyGHHueyQKi4Li7klvTZWzkHWZ3FaV+TDj8U1iT6Wnvd9Y
	 kE/Pwa9g4h4dtD3SC77hEevr4DMUtIg0kX8HZZYamt7hFaQdw7MUVXQWBpQfEh7AbV
	 2ZZsABcuKCtupGApKYF4IlzcAENotFKQY+ltnNACWksiLLMrdRpwieWWKKZR9R29ar
	 oM2TDiYlhSKng==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 46AF349B50;
	Sun, 29 Nov 2026 07:40:00 +0000 (UTC)
Message-ID: <330dc32c-1cbd-483f-899a-f23d26145542@birger-koblitz.de>
Date: Sun, 29 Nov 2026 08:39:59 +0100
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
Subject: Re: [PATCH net-next 2/2] net: usb: ax88179: Support NETIF_F_RXFCS and
 NETIF_F_RXALL on AX88179A
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
References: <20261127-fcs-v1-2-0c4ede015bf5@birger-koblitz.de>
 <179584816093.3135.9746795203481608268@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <179584816093.3135.9746795203481608268@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 28/11/2026 7:42 am, netdev-bot+sashiko@kernel.org wrote:> Thank you 
for your contribution! Sashiko AI review found 7 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 4 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] In ax88179a_rx_fixup()
>    (drivers/net/usb/ax88179a_devices.c:1061) the patch copies the 64-bit…
> - [Medium] Enabling only NETIF_F_RXALL, with NETIF_F_RXFCS off, also
>    turns on FCS appending.
> - [Medium] The new error accounting in ax88179a_rx_fixup() (lines
>    1083-1087) breaks the rtnl_link_stats64 rules.
> - [Medium] The new RXFCS/RXALL block in ax88179a_set_features() (lines
>    786-795) does an unlocked read-modify-write of ax179_data->rxctl…
> - [Low] The two functions that rebuild AX_RX_CTL use different chip-
>    version tests to force AX_RX_CTL_DROPCRCERR.
> - [Low] In ax88179a_set_features() the new RXFCS/RXALL block ignores the
>    return value of `ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2,…
> - [Low] The new AX_RX_CTL write in ax88179a_set_features() (line 794)
>    writes the cached rxctl, which always has AX_RX_CTL_START set,…
> 
> --
> 
> net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
> 
> This commit advertises NETIF_F_RXFCS and NETIF_F_RXALL on the AX88179A.
> It makes AX_RX_CTL_DROPCRCERR (FCS append) depend on those features.
> It also allows for a trailing FCS in the ax88179a_rx_fixup() length
> check and counts dropped and errored frames.
> 
>> diff --git a/drivers/net/usb/ax88179a_devices.c b/drivers/net/usb/ax88179a_devices.c
>> index 69095110e7043..a6b35ad7d5404 100644
>> --- a/drivers/net/usb/ax88179a_devices.c
>> +++ b/drivers/net/usb/ax88179a_devices.c
> 
> [ ... ]
> 
>> @@ -780,6 +782,18 @@ static int ax88179a_set_features(struct net_device *net, netdev_features_t featu
>>   		if (ret < 0)
>>   			return ret;
>>   	}
>> +
>> +	if (changed & (NETIF_F_RXFCS | NETIF_F_RXALL)) {
>> +		u16 rxctl = READ_ONCE(ax179_data->rxctl);
>> +
>> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
>> +			rxctl |= AX_RX_CTL_DROPCRCERR;
> 
> [Severity: Medium]
> Should enabling only rx-all also turn on FCS appending here? The same
> coupling is in ax88179a_reset() and ax88179_set_multicast().
> 
> The earlier commit in this series, "net: usb: ax88179: Make receiving FCS
> on AX88179A configurable", says this bit makes the MAC keep the FCS. It
> also says the bit "has no influence on dropping of corrupt frames". So
> rx-all does not seem to need it.
> 
> ax88179a_rx_fixup() expects the FCS under RXALL, but never trims it when
> NETIF_F_RXFCS is off:
> 
> 	skb_put(ax_skb, pkt_len);
This behaviour will be fixed in the next series version and the FCS 
trimmed when only RXALL is set.

> 
> With "ethtool -K <dev> rx-all on" and rx-fcs off, won't every frame reach
> the stack with 4 trailing FCS bytes? netdev-features.rst says rx-fcs is
> the feature that asks the NIC to append the FCS. It says rx-all only asks
> for errored frames to be received. Other RXALL implementations such as
> e1000e keep the two features independent. Bridged or non-IP frames would
> carry the stale FCS as payload.
> 
>> +		else
>> +			rxctl &= ~AX_RX_CTL_DROPCRCERR;
>> +		WRITE_ONCE(ax179_data->rxctl, rxctl);
>> +		ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
>
Setting AX_RX_CTL_DROPCRCERR also merely on RXALL is the safer choice
in case the hardware actually otherwise drops frames in cases that could 
not be tested. Due to the lack of a datasheet, the exact behaviour of
AX_RX_CTL_DROPCRCERR not understood, so this is the safer choice.

> [Severity: Medium]
> Is this read-modify-write of ax179_data->rxctl serialized against the
> other paths that write AX_RX_CTL?
> 
> ax88179a_mac_link_up() runs from the phylink resolve work and only holds
> medium_status_mutex:
> 
> 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
> 
> It can read rxctl before this block updates it and write after the
> hardware write here. The MAC then keeps the old DROPCRCERR state while
> dev->features shows the new one.
> 
> ax88179_set_multicast() also rebuilds rxctl and calls WRITE_ONCE(). If
> that happens between the READ_ONCE() and WRITE_ONCE() here, this block
> writes back stale PRO/AMALL/AM bits and the promiscuous or multicast
> change is lost.
> 
> Also, __netdev_update_features() calls ndo_set_features() before it
> updates dev->features. A set_multicast in that window computes
> DROPCRCERR from the old features and undoes the new setting.
> 
> Could this block share a lock with those paths?
ax88179_set_multicast() will be changed in the next version
to READ_ONCE the rxctl configuration, and merely change the bits
that are handled by ax88179_set_multicast(). This will mean that
no inconsistent rxctl will be written, although it may still be possible 
that a stale version of rxctl is used. However, the update to rxctl 
happens because the user re-configures it, and this is only an issue in 
the extremely unlikely event that at the same time the link actually 
gets established. If this happens the user would see that the operation 
did not succeed and will retry. This extremely unlikely case causes 
little harm and does not justify additional locking which would require 
also locking in ax88179_link_reset() for devices which cannot be tested 
due to lack of decades old hardware.
The potential harm outweighs the risk considerably, so this will not be 
changed, although it is mitigated by the additional changes in 
set_multicast().

> 
> [Severity: Low]
> The return value of ax88179_write_u16() is ignored and the function
> returns 0. If the control transfer fails, the core still commits the new
> RXFCS/RXALL bits to dev->features. ax179_data->rxctl also holds the new
> value, but the MAC keeps the old DROPCRCERR setting.
> 
> Should this check for ret < 0 and return it, like the VLAN control
> accesses earlier in this function?
> 
> [Severity: Low]
> The cached rxctl always has AX_RX_CTL_START set, so this write restarts
> the receiver. ax88179a_mac_link_up() deliberately stops RX while it
> reprograms the speed-dependent registers:
> 
> 	/* Stop RX/TX for link configuration */
> 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, AX_RX_CTL_STOP);
> 	ax88179_write_u8(dev, AX_ACCESS_MAC, AX88179A_MAC_PATH, 1, 0);
> 
> It restores AX_RX_CTL only at the end. set_features is not serialized
> with that sequence. Can it restart the receiver while the bulk-in setup
> is only partly programmed?
> 
> ax88179a_stop() writes 0 to AX_RX_CTL but leaves START set in
> ax179_data->rxctl. Toggling rx-fcs or rx-all on a down interface then
> turns the MAC receiver back on until the next ax88179a_reset().
> ax88179_set_multicast() skips devices that are not IFF_UP, but this path
> has no such check.
ax88179_set_multicast() will be changed in the next version
to READ_ONCE the rxctl configuration, and merely change the bits
that are handled by ax88179_set_multicast(). The issue with 
AX_RX_CTL_START therefore is fixed.


> 
>> +	}
>> +
>>   	return 0;
>>   }
> 
> [ ... ]
> 
>> @@ -1039,9 +1058,14 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   	pkt_end = 0;
>>   	while (pkt_cnt--) {
>>   		u64 pkt_desc = get_unaligned_le64(pkt_desc_ptr);
>> +		long features = dev->net->features;
> 
> [Severity: Medium]
> Does this truncate the feature mask on 32-bit kernels? netdev_features_t
> is u64. NETIF_F_RXFCS_BIT and NETIF_F_RXALL_BIT are bits 43 and 44 in
> include/linux/netdev_features.h, and a 32-bit long cannot hold them. So
> both this check and the !(features & NETIF_F_RXALL) test below would
> always see the features as off:
> 
> 	if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
> 		fcs_trailer = ETH_FCS_LEN;
> 
> ax88179a_set_features(), ax88179a_reset() and ax88179_set_multicast()
> program the hardware from the full u64 net->features. So the MAC appends
> the FCS while rx_fixup() assumes it does not.
> 
> On a 32-bit host rx-all would never deliver errored frames. Frames near
> the maximum MTU that carry the extra 4 FCS bytes would exceed
> hard_mtu + AX179A_RX_HW_PAD and be dropped without being counted.
> 
> Should this local be netdev_features_t, perhaps read with READ_ONCE()?
Yes, this is an issue and netdev_features_t will be used in the next 
series version.

> 
>>   		u32 pkt_len_plus_padd;
>> +		u32 fcs_trailer = 0;
>>   		u32 pkt_len;
>>   
>> +		if (features & (NETIF_F_RXFCS | NETIF_F_RXALL))
>> +			fcs_trailer = ETH_FCS_LEN;
>> +
>>   		pkt_len = FIELD_GET(AX179A_RX_PD_LEN, pkt_desc);
>>   		pkt_len -= (ax179_data->ip_align ? 2 : 0);
>>   		pkt_len_plus_padd = ((pkt_len + 7 + (ax179_data->ip_align ? 2 : 0)) & 0x7FFF8);
>> @@ -1050,10 +1074,18 @@ static int ax88179a_rx_fixup(struct usbnet *dev, struct sk_buff *skb)
>>   		if (pkt_end > hdr_off || (pkt_cnt == 0 && pkt_end != hdr_off))
>>   			goto err;
>>   
>> -		if (pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK) ||
>> -		    pkt_len > (dev->hard_mtu + AX179A_RX_HW_PAD) || pkt_len < 2 + ETH_HLEN) {
>> +		if (((pkt_desc & AX179A_RX_PD_DROP || !(pkt_desc & AX179A_RX_PD_RX_OK)) &&
>> +		     !(features & NETIF_F_RXALL)) ||
>> +		    pkt_len > dev->hard_mtu + AX179A_RX_HW_PAD + fcs_trailer ||
>> +		    pkt_len < 2 + ETH_HLEN) {
>>   			skb_pull(skb, pkt_len_plus_padd);
>>   
>> +			if (pkt_desc & AX179A_RX_PD_DROP)
>> +				dev->net->stats.rx_dropped++;
>> +
>> +			if (!(pkt_desc & AX179A_RX_PD_RX_OK))
>> +				dev->net->stats.rx_crc_errors++;
> 
> [Severity: Medium]
> Should rx_errors be incremented along with rx_crc_errors? The
> rtnl_link_stats64 comment in include/uapi/linux/if_link.h says rx_errors
> "must include events counted by @rx_length_errors, @rx_crc_errors".
> rx_fixup() returns 1 on this path, so usbnet's rx_process() does not add
> to rx_errors either.
> 
> These counters are only updated inside the drop branch. With
> NETIF_F_RXALL on, frames with RX_OK clear or DROP set skip this branch
> and go up the stack. Should they still be counted in rx_crc_errors?
> 
> Frames dropped only by the length checks (pkt_len > hard_mtu + ... or
> pkt_len < 2 + ETH_HLEN) don't update any counter, such as
> rx_length_errors. That doesn't match the commit message, which says
> dropped packets are counted.
> 
> Is every !RX_OK frame actually a CRC error? The same frame can also be
> counted in both rx_dropped and rx_crc_errors.
Will be changed in the next series version as suggested.


> 
> The commit message says:
> 
>      Count dropped packets and those with incorrect checksum.
> 
> Would "incorrect FCS" be clearer here, since "checksum" suggests L3/L4
> checksums?
Commit message will be changed to read incorrect FCS.

> 
>> +
>>   			/* Next RX Packet Descriptor */
>>   			pkt_desc_ptr++;
>>   			continue;
>> @@ -1216,12 +1248,14 @@ static int ax88179a_reset(struct usbnet *dev)
>>   	ax88179_write_u8(dev, AX_ACCESS_MAC, AX_TXCOE_CTL, 1, *tmp);
>>   
>>   	/* Configure RX control register => start operation */
>> -	rxctl = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_START | AX_RX_CTL_AP |
>> -		AX_RX_CTL_AMALL | AX_RX_CTL_AB;
>> +	rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
>>   	if (ax179_data->ip_align)
>>   		rxctl |= AX_RX_CTL_IPE;
>>   	if (dev->net->flags & IFF_PROMISC)
>>   		rxctl |= AX_RX_CTL_PRO;
>> +	if (dev->net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
>> +	    ax179_data->chip_version == AX_VERSION_AX88279)
>> +		rxctl |= AX_RX_CTL_DROPCRCERR;
> 
> [Severity: Low]
> This forces AX_RX_CTL_DROPCRCERR only when chip_version is
> AX_VERSION_AX88279. ax88179_set_multicast() uses a different test:
> 
> 	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
> 	    data->chip_version != AX_VERSION_AX88179A)
> 		rxctl |= AX_RX_CTL_DROPCRCERR;
> 
> ax88179a_bind() stores whatever AX_CHIP_STATUS reports and does not
> reject unknown values. For a chip version other than AX88179A or AX88279,
> reset() would clear the FCS-append bit and every later set_rx_mode would
> set it again. Such devices don't advertise RXFCS, so rx_fixup() would not
> expect the FCS. No current hardware is known to report such a version.
> 
> Could both sites share one predicate or helper?
> 
>>   	WRITE_ONCE(ax179_data->rxctl, rxctl);
>>   	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, rxctl);
>>
> 
This works for all known versions of the ASIX chips, so is correct and 
will not be changed.



