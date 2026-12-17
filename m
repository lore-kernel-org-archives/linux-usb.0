Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532268;
	b=aa0A8rhXVnjIYYohUCKyvkWBKDZCUaxIbJrPaPZOzw4wa+Lqk0IiT5eQ/nPysdWhOFW9
	 JR5tBAUovWjs+nDi7ktTyV2amsLC9DOAyHSUtACYX+gMFQtcteenrouUId4W2yLftqrNM
	 yg9qXhK0CMNAf+lz64tTi8yrtsPA7L6qbpgmvRKQAGslk5pZFc7GRfCjeZkn+iO5Gm2bR
	 G3c0syclMx389NFAtEQSb9OKO88+1pWlwhSKUvaM1WtJba5tPBqC2r2ulFvDoqVPsMIab
	 98KUHDPg8HDy1G7vMSrZbQ4T8jGHcvSSmx579Ttqre50s/CaDmXRj4FgYvq5CTQVWgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532268;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lFN6LRoDZcRr4ZVvYRUAREgF9+RoFAhpQgl5mKnGNuc=;
	b=MeYRRV7ZwEsi7aCzOYyz3kLE16dygdsK0augIIZIzOiCWxQ/Q0VEfbkge+/Lf45EVm1Y
	 zDfMU6CJqiImt1XISGTanctLiuPRQL2LzHW2HhQznVr09sbcArIw8MsQm1bk8pAXNt60M
	 D9EDDRqndVHgpYy8w9fYdqbHDyt1gRGkL3/mHfVV/12nHabJO/evjMYmCeHlc1xz+9FVY
	 Q2BO9pddP3lPtX79BgGSWiexcKbbd1+pgNurTKJ5Fc0PSmd4KpRTFsI2JfUyYPw6Adji2
	 KZV6cAXyphu+OiDeLJ6s27JHbOxpDJaKjcYJUZFQoH7IPonEcWb9MQE+brI9NgurBhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TNyPdt5/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CC6606A31D;
	Thu, 17 Dec 2026 18:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNyPdt5/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD11E1F000D9;
	Thu, 17 Dec 2026 18:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532268;
	bh=lFN6LRoDZcRr4ZVvYRUAREgF9+RoFAhpQgl5mKnGNuc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TNyPdt5/c+SVXDbSdgeDs9rsaJPS/dDwd6OGi5+n38+g1F0R3gnmsO+2Tygc1/ZQT
	 cK/cybhy+Wa6qWlvXOAFjkBhrG1bA2ROsbtaxJ8ZhTDOSVGbXJwKkJUaj17Z4pfrhV
	 k2eubxXhZE6uYXwsPA1cNwCmCrGrvlEPEfJpKE0I6oT3I+J5Rt2cZDPzIP4JfEzxfB
	 E7E12LdVC/Dl0gfZ+sP6mlAsTUdHrQza2gU5r08Ne8amBK7WwI4/wzbxPBPnJ6ZBNv
	 3E283KK8srRqqaAJ7LGiKAozc3qofw5hr5uPbe35lo6xCJydMkqiOUA9zPTZ9+Um6Y
	 ogrWDn5rC+enQ==
Subject: Re: [PATCH net] r8152: Initialize the tally counters in
 rtl8152_get_ethtool_stats()
From: netdev-bot+sashiko@kernel.org
To: weidongw@illinois.edu
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 17 Dec 2026 18:31:07 +0000
Message-ID: <179753226728.3147.7331571903850847054@kernel.org>
In-Reply-To: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
References: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch fixes only one caller of a bug that lives in a shared
  helper.

--

r8152: Initialize the tally counters in rtl8152_get_ethtool_stats()

This patch zero-initializes the on-stack struct tally_counter in
rtl8152_get_ethtool_stats(). When the device is inaccessible,
generic_ocp_read() returns -ENODEV without writing the buffer. The
uninitialized stack contents would then be copied to user space.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf3..d514509541a31 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -9075,7 +9075,7 @@ static void rtl8152_get_ethtool_stats(struct net_device *dev,
>  				      struct ethtool_stats *stats, u64 *data)
>  {
>  	struct r8152 *tp = netdev_priv(dev);
> -	struct tally_counter tally;
> +	struct tally_counter tally = {};

[Severity: High]
This fixes the tally. Can the same leak still be reached through the other
callers of generic_ocp_read()?

The commit message places the root cause in generic_ocp_read():

drivers/net/usb/r8152.c:generic_ocp_read() {
    ...
	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
		return -ENODEV;
    ...
}

The -EPERM early returns after it also leave the caller's buffer unwritten.
So does the kmalloc() failure path in get_registers().

ocp_read_dword(), ocp_read_word() and ocp_read_byte() follow the same
pattern as the tally. Each one has an uninitialized __le32 on the stack,
ignores the return value of generic_ocp_read(), and returns the result:

drivers/net/usb/r8152.c:ocp_read_word() {
	u32 data;
	__le32 tmp;
    ...
	generic_ocp_read(tp, index, sizeof(tmp), &tmp, type | byen);

	data = __le32_to_cpu(tmp);
    ...
}

These values reach user space through ocp_reg_read() and r8152_mdio_read().
Several ethtool getters use them. Like rtl8152_get_ethtool_stats(), they
only check usb_autopm_get_interface() and never test RTL8152_INACCESSIBLE:

  rtl8152_get_wol()->__rtl_get_wol()->ocp_read_word()
  rtl8152_get_pauseparam()->r8152_mdio_read(MII_BMCR/MII_ADVERTISE/MII_LPA)
  rtl_ethtool_get_eee()->r8153_get_eee()->ocp_reg_read(OCP_EEE_ABLE ...)
  rtl8152_get_link_ksettings()->ocp_reg_read(OCP_10GBT_CTRL/OCP_10GBT_STAT)

dev_ethtool_locked() lets unprivileged users issue ETHTOOL_GPAUSEPARAM,
ETHTOOL_GEEE and ETHTOOL_GLINKSETTINGS.

rtl8152_ioctl(SIOCGMIIREG) tests RTL8152_INACCESSIBLE only on entry. Inside
ocp_reg_read(), the ocp_write_word() of PLA_OCP_GPHY_BASE can fail. In that
case r8152_control_msg() calls rtl_set_inaccessible(). The next
ocp_read_word() can then return up to 16 bits of stack in data->val_out.

The flag can be set while the netdev is still registered:

  - on any failed control transfer after probe
  - in rtl8152_disconnect(), before unregister_netdev()
  - on the RTL_VER_17 backup-restore timeout

Would it be better to fill the buffer in generic_ocp_read() on its early
returns, and in the kmalloc() failure path of get_registers()? For example,
memset(data, 0xff, size) would match what get_registers() already does
when the control transfer fails. That would cover every caller, and the
initialization added here would no longer be needed.

>  
>  	if (usb_autopm_get_interface(tp->intf) < 0)
>  		return;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-kbug-l2877-v1-1-8c9b8371f041%40illinois.edu
