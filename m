Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418772;
	b=oqj4NhrkojH1DcH537qI/y6budrNJZfyr5jHuU9mYthkEjuC5czv0hzkz+bRXaj87Er7
	 oK5p2XmX7UOcodxmLQx6xRiN3NNkDmBke8hvM/HjD8sHWS2rHFSlhkZkXVcc36IdNgZV/
	 xVsQU/qJeIJdlZ/O6JX81zAzMPGlcHL3kX2pc2nj+HWgOaeEYsildRr38VxjhH2/cfMrL
	 VZHzcvoRZ/MoJAPYNG0AyJHE4FUsXxS8lJR/LwoWSWCtS8zzkEAg43PjCS9B4Pm+EJ2qe
	 Ypfl5wyoxEzvcWEAV6qMbD9V4SEYfPPV4CxB6V/pQJyj5d0BytM5/2lg4AhOlgzRsJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418772;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=a49j/Br5i4avO6bxO0q8PShU4gTOJtcGykIUi2XKwAI=;
	b=RckBuwPbR3o/HwR5XN5T6vCxuhykgTEentByvaIkRUCdPjPfwXH5PEVUHTVEHCTMRpcW
	 mWBpL5aU6bUajTY5qtYHd6qvZnb2a9MGh7U9ji/S9NjytuDCOAthkbzCeltwwLLZ0oHO/
	 1xqU63VYDqYGftziz4ZvZGvGbPXR7UuIFITZO406fqfroxyVKmUTEffvElR0iWovn6XG7
	 lI62EspCNXJv/iFx2WmnxFInsc85zpfBdG2dKONMOlKkIjW2UytPmFoa4rCs1Aw7z7ehP
	 ZjK00ZlTQ+XUxwkoZ14ziowu+A1J/JHA8qSEsGa/HEFFsHwiHq5c3OX6OYe2e1f6HXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=N6tlIj2w;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b="bR/7P9wR";
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBE9606A322;
	Fri,  4 Dec 2026 21:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDBE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=N6tlIj2w;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=bR/7P9wR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796418763;
	bh=X3Z7TcVYzprl4XkUkwdC3ALJ5hH9VwdsNV5Vi58HAcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N6tlIj2wdC9Ueck/kvQesTEE5SkTjdhGjrqvwI2BTnqmCECCX7wl841S//MPZ4vGP
	 2y/NqvPHPzaw9JzLcclafw2vd4dKdDclH4v9BCuHR4c/ggXHLhStoXoKNZAS7Gyxev
	 NvFrGdhoOy/magGbaIB/KLniO8eBjWzaHKCQ7Chnm253z3gSv+skjzsuyhHBhskJvC
	 P6BvDaL8lGSigUXTGwPBpsP3mQe5oU8OoRXor+LCxBHIS9uNlqZMmWswmUdKEB6CCa
	 FZaDn7Y/MeYL+hFZU9XURjo7CWpFz8G2rGTCYeI3Kegiu+6WuC5RIrL94hX+833Hm2
	 PRkLpfrR2Cc5w==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id D5C294A2B7; Fri,  4 Dec 2026 21:12:43 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796418762;
	bh=X3Z7TcVYzprl4XkUkwdC3ALJ5hH9VwdsNV5Vi58HAcI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=bR/7P9wRlC3wKaYwIv4WIjoMlEgc9+ZmsCb+E6nT5w04G5RsZD6VsL7kkesU2waGl
	 bL73uP3kom5UuRxS9kBWzeM2H6NyN+6Fyo2baMSyYbWr5EMozJoY/QlJl8Yy5A2jUf
	 +bF5YOa+QSvaLitwenqKv541Z7Q+Eh6Duy/j4OQktbZlxEGwmEh5LzOkArQVLxc/m6
	 2Frlj9g9I1q5n42vcJBeoZUXuxrml6irDRjylLNDcrWgutXRVKuA6rYzUembeOuOe9
	 ZjIMdcpE0ThQNt64+pAB7lEd1ZMModLEsX/eXaHB87oZJP4WKuYlYG6cMX5+bpo27R
	 NOLC4ltI7m6mw==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 9D5364A2AF;
	Fri,  4 Dec 2026 21:12:42 +0000 (UTC)
Message-ID: <a5667685-b095-4f54-ac05-412e70987c74@birger-koblitz.de>
Date: Fri, 4 Dec 2026 22:12:28 +0100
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
Subject: Re: [PATCH net-next v3 1/2] net: usb: ax88179: Make receiving FCS on
 AX88179A configurable
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu
References: <20261201-fcs-v3-1-6c355917b17e@birger-koblitz.de>
 <179637234868.3146.1585314112375922296@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <179637234868.3146.1585314112375922296@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 04/12/2026 9:19 am, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] ax88179_set_multicast()
>    (drivers/net/usb/ax88179_lib.c:359-365) now picks its starting rxctl…
> - [Medium] ax88179_set_multicast() now does an unlocked read-modify-write
>    of data->rxctl: READ_ONCE, clear IPE/DROPCRCERR/PRO/AMALL/AM, then…
> - [Low] For chip_version >= AX_VERSION_AX88179A (AX88179A, AX88772D,
>    AX88279), ax88179_set_multicast()…
> 
> --
> 
> net: usb: ax88179: Make receiving FCS on AX88179A configurable
> 
> This patch changes ax88179_set_multicast() so that AX_RX_CTL_DROPCRCERR is
> set on the AX88179A only when NETIF_F_RXFCS or NETIF_F_RXALL is enabled.
> For chips with chip_version >= AX_VERSION_AX88179A, the rxctl value is now
> built from the cached data->rxctl, not from a fixed baseline. The
> behaviour of the older AX88179 is meant to stay the same.
> 
>> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
>> index 821ee9cd8ded1..353b3a7479308 100644
>> --- a/drivers/net/usb/ax88179_lib.c
>> +++ b/drivers/net/usb/ax88179_lib.c
>> @@ -352,14 +352,22 @@ void ax88179_set_multicast(struct net_device *net)
>>   	struct usbnet *dev = netdev_priv(net);
>>   	u8 *m_filter = ((u8 *)dev->data);
>>   	struct ax88179_data *data;
>> -	u16 rxctl = 0;
>> +	u16 rxctl;
>>   
>>   	data = dev->driver_priv;
>>   
>> -	rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
>> +	if (data->chip_version >= AX_VERSION_AX88179A) {
>> +		rxctl = READ_ONCE(data->rxctl);
>> +		rxctl &= ~(AX_RX_CTL_IPE | AX_RX_CTL_DROPCRCERR | AX_RX_CTL_PRO |
>> +			AX_RX_CTL_AMALL | AX_RX_CTL_AM);
> 
> [Severity: Medium]
> 
> When chip_version >= AX_VERSION_AX88179A, this branch now starts from the
> cached data->rxctl instead of AX_RX_CTL_START | AX_RX_CTL_AB. It never adds
> START or AB back. The cache is only initialized by ax88179a_reset(). What
> happens if this runs on the legacy ax88179_178a.c path?
> 
> ax88179_bind() zero-allocates the private data:
> 
> drivers/net/usb/ax88179_178a.c:ax88179_bind() {
>      ...
> 	ax179_data = kzalloc_obj(*ax179_data);
>      ...
> }
> 
> It then reads chip_version from AX_CHIP_STATUS and does not reject values
>> = AX_VERSION_AX88179A. The legacy driver_info is picked only by USB
> VID/PID. That covers the 0b95:1790 vendor-interface catch-all entry and
> the OEM entries (D-Link, Sitecom, Samsung, Lenovo, Belkin, Toshiba, MCT,
> Allied Telesis).
> 
> ax88179_reset() starts RX from a stack buffer and never stores the value
> in ax179_data->rxctl:
> 
> 	*tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
> 		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
> 	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);
> 
> If AX179A-class silicon (chip_version 6 or 7) is bound through this path,
> would open go like this?
> 
> __dev_open()
>    dev_set_rx_mode()
>      ax88179_set_multicast()
>        rxctl = 0 & ~(...);              /* no START, no AB */
>        WRITE_ONCE(data->rxctl, rxctl);
>        ax88179_write_cmd_async(dev, AX_ACCESS_MAC, AX_RX_CTL, ...);
> 
> ax88179_link_reset() would then write the same START-less value back on
> every link reset:
> 
> 		ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2,
> 				  &ax179_data->rxctl);
> 
> Wouldn't that leave the RX engine stopped and broadcast reception off?
> 
> Before this patch the legacy path always rebuilt the value with
> START | AB, whatever chip_version said. The second patch in the series
> does not seem to change this.
> 
> I could not confirm that any shipping device puts AX179A-class silicon
> behind one of the legacy table entries. Still, nothing in the code
> prevents it.
This is wrong from the AI because these devices do not exist, the legacy 
driver only supported legacy devices.


> 
> [Severity: Low]
> 
> AX_RX_CTL_AP is not in this mask, so is it intended that AP now stays set
> on AX179A-family chips? ax88179a_reset() puts it into the cache:
> 
> 	rxctl = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_START | AX_RX_CTL_AP |
> 		AX_RX_CTL_AMALL | AX_RX_CTL_AB;
> 
> Before this patch, the first ndo_set_rx_mode call rebuilt rxctl from
> START | AB | DROPCRCERR, which cleared AP. Now AP survives every rx-mode
> update on the AX88179A, AX88772D and AX88279.
> 
> The commit message only covers the DROPCRCERR/FCS change. Could it also
> mention the switch to a read-modify-write of the cached value, and this
> change to the filter mode? That switch is also what makes this function
> depend on data->rxctl being initialized, as noted above.
> 
>> +	} else {
>> +		rxctl = (AX_RX_CTL_START | AX_RX_CTL_AB | AX_RX_CTL_DROPCRCERR);
>> +	}
>>   	if (data->ip_align)
>>   		rxctl |= AX_RX_CTL_IPE;
>> -
>> +	if (net->features & (NETIF_F_RXFCS | NETIF_F_RXALL) ||
>> +	    data->chip_version != AX_VERSION_AX88179A)
>> +		rxctl |= AX_RX_CTL_DROPCRCERR;
> 
Commit message will be modified.

> [Severity: Medium]
> 
> This is an unlocked read-modify-write of data->rxctl, and DROPCRCERR is
> derived from net->features. Can it race with ndo_set_features?
> 
> Later in this series, the "Support NETIF_F_RXFCS and NETIF_F_RXALL" patch
> makes ax88179a_set_features() do its own read-modify-write. It calls
> READ_ONCE() on ax179_data->rxctl, toggles DROPCRCERR, stores the result
> with WRITE_ONCE() and then does a synchronous AX_RX_CTL write. All of this
> runs under RTNL only.
> 
> ndo_set_rx_mode runs under netif_addr_lock and can be reached without
> RTNL, for example by an unprivileged IPV6_ADD_MEMBERSHIP:
> 
> ipv6_sock_mc_join()
>    dev_mc_add()
>      __dev_set_rx_mode()
>        ax88179_set_multicast()
> 
> Also, __netdev_update_features() only updates dev->features after
> ndo_set_features() returns:
> 
> 	err = dev->netdev_ops->ndo_set_features(dev, features);
> 	...
> 		dev->features = features;
> 
> With "ethtool -K ethX rx-all on", the interleaving could be:
> 
> CPU1 (set_features)               CPU2 (ax88179_set_multicast)
> sets DROPCRCERR in cache and hw
>                                    sees RXALL still clear
>                                    clears DROPCRCERR
>                                    async AX_RX_CTL write lands last
> dev->features gains RXALL
> 
> After that, ax88179a_rx_fixup() sets fcs_trailer = ETH_FCS_LEN and
> subtracts it from pkt_len because RXFCS is off, but the hardware no
> longer appends the FCS. Wouldn't every received frame then lose 4 bytes
> of payload until the next rx-mode change? Turning rx-fcs or rx-all off
> would hit the reverse case and leave a 4-byte trailer on every frame.
> 
> The two read-modify-write paths can also lose each other's PRO/AM/AMALL
> updates. ax88179a_mac_link_up() then writes the stale cache back to the
> hardware. It holds medium_status_mutex, which neither writer takes:
> 
> 	ax88179_write_u16(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, READ_ONCE(ax179_data->rxctl));
> 
> The second patch in the series fixes the resume case by deriving
> DROPCRCERR from the features in ax88179a_reset(). It doesn't seem to fix
> this race, and it adds the second writer. Should these writers share a
> lock?
> 
>>   	if (net->flags & IFF_PROMISC) {
>>   		rxctl |= AX_RX_CTL_PRO;
>>   	} else if (net->flags & IFF_ALLMULTI ||
> 
> [ ... ]
> 
Locking via a mutex will be added to protect AX_RX_CTL/rxctl.

