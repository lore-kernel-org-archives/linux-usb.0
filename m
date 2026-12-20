Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728077;
	b=tjxivNgsE7WzDwfLGt90g8t8Lr6f40rlGxJ1DBglM4s5qj+AkopiWwkvUtmcHmk2R7Jz
	 Eral6lcakVxc34C4aqKvXVAr6vE4OSnaV5HxOMAtcIVibSNO4WxZhZ6ifz2fZRAiSYyPT
	 Msqnc7knx9bw6BgNiuvqgLos44BuWL2TNgrEil5+N1nvFH5BTuU7fChP2/pMjzEzpc0ZO
	 eAoj+d6PYI/R31YB6Puv+msGOdcGbDFbIOXNdxw1XXuhETEYJCaE03C1GWWKzrloBBW/n
	 rI6mfJrD8OgdZ7upecnA+23atEfUmt6zHmxRvqNBMro411Tifmjn3IQzp9jhQVdKSfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728077;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TZecqpd+nnR9go778id/MFYEC49jf3XTbLuxKKbsVCM=;
	b=lBKW8j6ssG/2hKDMP5ntEncLntHujjWmfuPH0ArY9/mSqGPnO2wj8xOVc+X5auwskClK
	 Ketqf1IRpP0D5Gqv7zGuADYD+kPp1Aw92o2BpsWF1PNJ/YIzzs0IGNxlzU29Mi4YYnRgK
	 A8AgG2Dt61bC9geq6eBVKNWZRRlIUiMYKwVMIW63r+xLCUhqKMKkrul22AEr53pEA/vZA
	 IUa+vb/Sb8FWxpUxtCFUljeY13MDSRbLeKB1zk1APMjtqjXXRJTd9GYC9m6NjWS437rrm
	 7e2a+KpWGSJAv4QkZ6JLvu6dzu9ZM2MHCEh9EMzySr2mt1Xeo6TORr8EmCwq36+RWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHXNmCyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCD9606A334;
	Sun, 20 Dec 2026 00:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHXNmCyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849591F000D9;
	Sun, 20 Dec 2026 00:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728077;
	bh=TZecqpd+nnR9go778id/MFYEC49jf3XTbLuxKKbsVCM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=EHXNmCywYkRM52hrGgP3/5ZbU2NeSBzE3dA54tk0WtrdP9Z3+Q7nYgCMnm1IM2XMh
	 j7JYmTqpKirhuBGNFjyJPVjKDL1AqLDHHZgW95NprSOe17yniHysbkgP14rxfidMuU
	 xVIl2rCSxhjcfJTagladuomWGaVUEkALYYR1/F5DL7oLMJqhuh3lJPVs49MmiefDc2
	 ssK24GW17yn9U0dBP+IEkpV1l6XeUtbh3BERc733hjmyapWkvXjnEk2npgl2jcF2r6
	 IO0kwoWKWRmSHQTZB7WuO2DJRCIX/mXdAAnQNxqYAmaHKNeZXmW0F6jsLL1Ra+hrp6
	 u0L2/9n9P8vbA==
Subject: Re: [PATCH net-next v12 05/12] r8152: split r8156_init by generation
 and factor out wait_autoload_done
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:36 +0000
Message-ID: <179772807605.3147.10148015770102186832@kernel.org>
In-Reply-To: <20261218053749.45769-6-nic_swsd@realtek.com>
References: <20261218053749.45769-6-nic_swsd@realtek.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message says "No functional change intended", but the
  new wait_autoload_done() helper in drivers/net/usb/r8152.c does not…

--

r8152: split r8156_init by generation and factor out wait_autoload_done

This splits r8156_init() into r8156_init() for RTL8156/RTL8156B and
r8157_init() for RTL8157/RTL8159. It also moves the repeated
PLA_BOOT_CTRL AUTOLOAD_DONE polling loop into a new wait_autoload_done()
helper built on read_poll_timeout(). The r8153 init and UPS paths are
converted to use the helper too.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index bca9f607e0f37..aa07659a30544 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -4178,6 +4178,23 @@ static u16 r8153_phy_status(struct r8152 *tp, u16 desired)
>  	return data;
>  }
>  
> +static int wait_autoload_done(struct r8152 *tp)
> +{
> +	u16 ocp_data;
> +	int ret;
> +
> +	ret = read_poll_timeout(ocp_read_word, ocp_data,
> +				test_bit(RTL8152_INACCESSIBLE, &tp->flags) ||
> +				(ocp_data & AUTOLOAD_DONE),
> +				20000, 10 * USEC_PER_SEC, false, tp,
> +				MCU_TYPE_PLA, PLA_BOOT_CTRL);
> +
> +	if (ret)
> +		dev_err(&tp->intf->dev, "autoload done timeout\n");
> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : 0;
> +}

[Severity: Low]
The commit message says "No functional change intended". Does
wait_autoload_done() keep the timing of the loops it replaces?

The removed loops in r8153_init(), r8153b_init(), r8153c_init(),
r8156_init(), r8153b_ups_en() and r8153c_ups_en() were bounded by an
iteration count:

	for (i = 0; i < 500; i++) {
		if (ocp_read_word(tp, MCU_TYPE_PLA, PLA_BOOT_CTRL) &
		    AUTOLOAD_DONE)
			break;

		msleep(20);
		...
	}

That gives a worst case of 500 synchronous USB control reads plus 500
msleep(20) calls. This is at least 10 seconds plus the read latency, and
longer with msleep() jiffy rounding (roughly 12 to 15 seconds with HZ=250
or HZ=100).

With sleep_us = 20000 and timeout_us = 10 * USEC_PER_SEC,
read_poll_timeout() uses a fixed 10 second ktime deadline. Between reads
it sleeps with usleep_range(5001, 20000). So the maximum wait is shorter,
and polling can run up to about four times as often.

A plain timeout still returns 0. Suppose a chip's autoload takes longer
than 10 seconds but would have finished within the old bound:

  - r8153b_ups_en() and r8153c_ups_en() now go on to
    tp->rtl_ops.hw_phy_cfg() before autoload is done.
  - The init paths go on to r8153_phy_status() and the rest of bring-up
    before autoload is done.

Before this patch, both kept waiting.

The "autoload done timeout" dev_err() is also new. None of the old loops
printed anything on timeout.

wait_autoload_done() still uses the same read_poll_timeout() parameters
at the end of the series.

Could the commit message describe these timing and logging changes? Or
should the helper keep a bound equivalent to the old 500 x msleep(20)?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
