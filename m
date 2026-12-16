Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398125;
	b=s/pBlZMqSVNnogMxk6HMQupcf9WdonwBe62xrJl5bkVh9uqoIFR26cmMILJSvtIbcugI
	 n8Fa3rJ01SiRy6Euffn5ytDOsbD4/12OPiWkz7+rkPIhdAbMdoqfAKqagmjA4FrgdEV9u
	 Twm3ma3+YSWuzJm+tE4g5g7KwBGMSY+Elgd/WJGjSQRrFJbfd0uOC23kXFh7DyARWBwEQ
	 lV9T41D/LcXIClcPm9r0xPM/E2LlncD7011MmDVco9ScyASxl1IewseM65ZnXJ95Y4fcF
	 6l7V99Of71UtTqNtWwG7YyyJ3O3thgn4JbtVk/kNRurirpDhjTYmI6QSgUlJtY2OWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398125;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wXbDS0KjOPP5rsxeFsk2PCFr+zYKVkpWbMDs2Pq2khM=;
	b=1cAFmXn81sL4busly/H76bgHqRNY8HSRmUdHQBoiJUa6pWsLzusPRidk/vBY5gDQ23av
	 CoAFTrDO3tpG550kJ6cgYf3tk36T+WRrqUMyybbwdwXF8Ch9ndxo8UumzRy6my0estbpX
	 CB5l2xqvMYbBlJxMfkxqejPVN4YOhRyhZvDmGHO6z4ixeml/58q6d+uE0w9moeQByUCe0
	 Dgl/J6NlV4M+LnkOKptBG+3dhCr4Mf2BD+URqXIQ60SF7sMfOHJkr67g40poEQVmsKmUU
	 Y6D6yacux8BVjNgkVmna1+QrpaX4BTK3Uk3dz04YpqTtm5oo4mqjSD7/1xZGoJMzbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=hE9BHw0o;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=hE9BHw0o;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC4E606A31D;
	Wed, 16 Dec 2026 05:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=hE9BHw0o;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=hE9BHw0o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398122;
	bh=EmldW+dTbiJFk1SU7R9SAfqkQdwq1gc4jtlqFkfTP40=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hE9BHw0oHFfks5iiswCFQTKcZubT6uOlfSq0U4VXw7tS+Y8SQPl/hjY8qxaRslq3c
	 ourCDqbn0v/S9V8js37+B9sxWqXvRhak58/vglYK8m4viw2G+wj7TB9+Gv1br803Uu
	 qJMlBl09V6cj26rpLpHZBrdnblMabTn0YikTP1BQ3PxKJAWwUOAFmwzFErVYAUKJea
	 uJ2mO5/shvDlO6K0CEszr3c3s32l2HS5ZO7RUIDOZ2oAltYJ9PHf7tz04mvCNvb1RR
	 KVi3gF2zxuKJ+pcrTXZIGumXhtoqn3YptMikFb9uZ3UWiBfEmgmGGB72Tny5EDpyKG
	 R7QFS4IbEcinw==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id DA8FB4A1A8; Wed, 16 Dec 2026 05:15:22 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1797398122;
	bh=EmldW+dTbiJFk1SU7R9SAfqkQdwq1gc4jtlqFkfTP40=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=hE9BHw0oHFfks5iiswCFQTKcZubT6uOlfSq0U4VXw7tS+Y8SQPl/hjY8qxaRslq3c
	 ourCDqbn0v/S9V8js37+B9sxWqXvRhak58/vglYK8m4viw2G+wj7TB9+Gv1br803Uu
	 qJMlBl09V6cj26rpLpHZBrdnblMabTn0YikTP1BQ3PxKJAWwUOAFmwzFErVYAUKJea
	 uJ2mO5/shvDlO6K0CEszr3c3s32l2HS5ZO7RUIDOZ2oAltYJ9PHf7tz04mvCNvb1RR
	 KVi3gF2zxuKJ+pcrTXZIGumXhtoqn3YptMikFb9uZ3UWiBfEmgmGGB72Tny5EDpyKG
	 R7QFS4IbEcinw==
Received: from [IPV6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb] (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id D37A24A194;
	Wed, 16 Dec 2026 05:15:21 +0000 (UTC)
Message-ID: <91683901-1eb5-4585-81ac-fc3192619836@birger-koblitz.de>
Date: Wed, 16 Dec 2026 06:15:10 +0100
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
Subject: Re: [PATCH net-next v6 1/2] net: usb: ax88179: Make
 AX_RX_CTL_DROPCRCERR setting chip dependent
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org, benjamin.larsson@genexis.eu,
 Willem de Bruijn <willemb@google.com>
References: <20261208-fcs-v6-1-373023f21361@birger-koblitz.de>
 <179695390497.3148.8583000220786810342@kernel.org>
From: Birger Koblitz <mail@birger-koblitz.de>
Content-Language: en-US
In-Reply-To: <179695390497.3148.8583000220786810342@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/12/2026 2:51 am, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The new read-modify-write branch in ax88179_set_multicast()
>    (drivers/net/usb/ax88179_lib.c:359-367) is chosen only by the chip…
> - [Low] This Fixes-tagged patch includes a second behaviour change that
>    the commit message does not explain.
> 
> --
> 
> net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent
> 
> This patch stops setting AX_RX_CTL_DROPCRCERR on AX88179A/AX88772D. On
> those chips the flag makes the MAC leave the FCS attached to received
> frames. The flag stays set on AX88179 and AX88279.
> 
> The patch also makes ax88179_set_multicast() read-modify-write the cached
> rxctl value on AX88179A-family chips.
> 
>> Use read-modify-write for the changes to rxctrl on AX88179A/AX88279.
> 
> [Severity: Low]
> Could the commit message say more about why the read-modify-write is part
> of this fix?
> 
> The clear mask in ax88179_set_multicast() includes AX_RX_CTL_DROPCRCERR.
> So the RMW does not change FCS handling in this patch. It looks like
> groundwork for the later "net: usb: ax88179: Support NETIF_F_RXFCS and
> NETIF_F_RXALL on AX88179A" commit.
> 
> The RMW does change the RX filter bits, though. ax88179a_reset() sets
> AX_RX_CTL_AP:
> 
>      rxctl = AX_RX_CTL_START | AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
> 
> Before this patch, the first ndo_set_rx_mode call after open cleared
> AX_RX_CTL_AP. With the RMW, the bit now stays set through every rx-mode
> update on AX88179A/AX88772D/AX88279. Is that intended? If so, could the
> message mention it?
> 
> The message also doesn't state the user-visible symptom being fixed.
> ax88179a_rx_fixup() copies pkt_len bytes and never trims an FCS. So since
> 7d573278f9a5, every frame on AX88179A/AX88772D has reached the stack with
> 4 trailing FCS bytes.
> 
> Since this carries a Fixes: tag, would stating the symptom help stable
> backporters decide whether the RMW hunk belongs in the fix?
> 
I believe the commit message to be good enough, especially since it 
mentions the commit being fixed, which is still only found in net-next.

>> diff --git a/drivers/net/usb/ax88179_lib.c b/drivers/net/usb/ax88179_lib.c
>> index 821ee9cd8ded1..8b9fafb7139a4 100644
>> --- a/drivers/net/usb/ax88179_lib.c
>> +++ b/drivers/net/usb/ax88179_lib.c
>> @@ -352,11 +352,19 @@ void ax88179_set_multicast(struct net_device *net)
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
> Can this branch run while data->rxctl is still 0?
> 
> ax88179_set_multicast() is also the ndo_set_rx_mode of the legacy driver
> in ax88179_178a.c. Only ax88179a_reset() fills the rxctl cache.
> 
> This branch is chosen only by the chip version the hardware reports.
> ax88179_bind() allocates driver_priv with kzalloc. It reads chip_version
> from AX_CHIP_STATUS and does not reject AX88179A or AX88279:
> 
> drivers/net/usb/ax88179_178a.c:ax88179_bind() {
>      ...
> 	ax179_data = kzalloc_obj(*ax179_data);
>      ...
> 	ax179_data->chip_version = (ax179_data->chip_version & 0xf0) >> 4;
> 	ax179_data->is_ax88772d = 0;
> 	ax179_data->ip_align = 1;
>      ...
> }
> 
> ax88179_reset() then programs AX_RX_CTL from a local variable. It never
> stores that value in ax179_data->rxctl:
> 
> drivers/net/usb/ax88179_178a.c:ax88179_reset() {
>      ...
> 	*tmp16 = AX_RX_CTL_DROPCRCERR | AX_RX_CTL_IPE | AX_RX_CTL_START |
> 		 AX_RX_CTL_AP | AX_RX_CTL_AMALL | AX_RX_CTL_AB;
> 	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2, tmp16);
>      ...
> }
> 
> Suppose an AX88179A-family chip binds through a legacy products[] entry.
> That could be a 0b95:1790 with a bcdDevice other than
> 0x0200/0x0300/0x0400, or a third-party ID such as Lenovo 17ef:304b.
> 
> In that case, this path builds rxctl from AX_RX_CTL_IPE plus possibly
> PRO/AMALL/AM:
> 
> dev_open()->dev_set_rx_mode()->ax88179_set_multicast()
> 
> Both AX_RX_CTL_START and AX_RX_CTL_AB are cleared.
> 
> That value is cached and written to the MAC. ax88179_link_reset() writes
> it again on every link change:
> 
> 	ax88179_write_cmd(dev, AX_ACCESS_MAC, AX_RX_CTL, 2, 2,
> 			  &ax179_data->rxctl);
> 
> Wouldn't that leave RX stopped on such an adapter? Before this patch, the
> function always started from START|AB|DROPCRCERR, whatever the chip
> version.
> 
> It isn't clear whether shipping hardware actually enumerates through a
> legacy-routed ID.
> 
> This also seems to persist to the end of the series. "net: usb: ax88179:
> Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A" adds rx_ctl_lock and
> the deferred work to the legacy bind, but still never sets rxctl. The
> deferred work writes READ_ONCE(data->rxctl) as-is.
> 
There is no such hardware, which would fall into that crack, and 
hardware based on the AX88179 is not longer produced since 5 years.

