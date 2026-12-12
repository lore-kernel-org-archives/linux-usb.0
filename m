Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065606;
	b=sdngUemij+J6xQzXyb4lvVjxZ1qIa9e3FyvaT10Q/A7kJqAWiWhJYupKTpSCBtj7B8ET
	 r25I3ClKCgOqqnJuFOdhfx1PQpoLW8z5IVSU9VMmtrxDWFO0pnaHw8PiNjcGqHnrrA8Hm
	 ZR9d8N2Zgx1XXvHLFaIdKEgpX44SsohTCQzuMWr66ImbWBqsblBsrzKCivSqBdeM2PeEa
	 PyWh8DlTbeqSr3BQER+UtP97RvW+pCbhfpRqWducVyThJPBlBHcVsS+gfJGF+Hmf2iMXk
	 vOUVTkw3V/CzRxH7XotGJzp24eM+Qo5FApzoQ6cjqwnDyd2VyyNr9ctOeAuR/ntNJDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065606;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qItiCbhoYWV6EKRH46dGDJD3pzhZvz7+lpbyKw58oKM=;
	b=uedy715zf4YsS52aQhIa6lil1dRZO1OJrSsadrMA0ZiLUNcTUzLPUzIXUJa4Mk8H0NB4
	 3mpIw+dRKEGOyo/gR9TFoe4FscuuHpWGGPbDe4Bemd0lkym5G5FAdFD7wCHL+P/xhhgyR
	 tViUAciocuqekvfCb2hrkFZHS90xTs2HPOWeuNoIeDhcg9f1VDYTA4A6KF3VCTKEPUAyS
	 0evtLL0LLtlw0jaj6yr+k6fSLmdp11ZQE0XTobhnpWbmY5lcKnIZj2J1zAs40h70GHie6
	 fkzEp58Z3C6ddi4iZl1NZBxLBzc/rwRF/FR1chI/krgqCT4EEVM7Xw4BKNjKvR7WABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHTZ6dSs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65F860A260A;
	Sat, 12 Dec 2026 08:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHTZ6dSs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18E91F01569;
	Sat, 12 Dec 2026 08:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065606;
	bh=qItiCbhoYWV6EKRH46dGDJD3pzhZvz7+lpbyKw58oKM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NHTZ6dSsFDMo+B2+q1epLxAnWKisp3wZDZHrDUSU2O8s5Ge53Wq7mgRVy6i6/ntJq
	 jSClrO5crc6VMN5zLIT4iGlsS1QQiFQrmyBUPrkXBe8RY8xWOG7mLL+OwHgbaUOAtK
	 OZZzMUZyfvbmii7HktwzuIs31R4OcfJ/rHg+f8O3OwM3CSzhdKlJUA8+gwafSHTvdU
	 1qI8QxtUMzXJ0pfbru6FJkFHnKyDxy4pU3hNwrZ86yOYzBP4dl6iBAh+xF46K9Wsso
	 15BWmUaj1pA2Jaz4L9LEdQb29t2FULCUAz9Sxf1DMJL+6eg3c32ytG2Y9mT8g+O3Mp
	 updUG9iaAPy9A==
Subject: Re: [PATCH net-next v11 05/12] r8152: split r8156_init by generation
 and factor out wait_autoload_done
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:25 +0000
Message-ID: <179706560527.3148.10772663047404834610@kernel.org>
In-Reply-To: <20261208072343.2411-6-nic_swsd@realtek.com>
References: <20261208072343.2411-6-nic_swsd@realtek.com>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] r8152: wait_autoload_done() exposes uninit stack return in
  ocp_read_word()

--

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -4177,6 +4177,23 @@ static u16 r8153_phy_status(struct r8152 *tp, u16 desired)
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
> +
>  static void r8153b_ups_en(struct r8152 *tp, bool enable)
>  {
>  	if (enable) {

[Severity: Medium]
read_poll_timeout() evaluates the op before the condition, both on the
first iteration and after every sleep, so ocp_read_word() is now called
on PLA_BOOT_CTRL even when RTL8152_INACCESSIBLE is already set. In that
case generic_ocp_read() bails out with -ENODEV without writing to tmp,
and ocp_read_word() shifts, masks and returns an uninitialized stack
value.

The loops being replaced did not do that. The ones in r8153b_ups_en()
and r8153c_ups_en() tested RTL8152_INACCESSIBLE before each read, and
the others in r8153_init(), r8153b_init(), r8153c_init() and
r8156_init() tested it right after msleep(), before the next read.

With the helper, two cases now return uninitialized data from
ocp_read_word():

- a disconnect during the sleep, in any of the converted callers
- a failed USB_MISC_0 read right before the call in the ups_en paths;
  get_registers() fills in 0xff, so PCUT_STATUS still reads as set
  while the flag gets set

Functionally the value is discarded because test_bit() short-circuits
the condition. However, with CONFIG_KMSAN and the default
CONFIG_KMSAN_CHECK_PARAM_RETVAL=y the return value of ocp_read_word()
is checked eagerly, so an ordinary unplug during init or resume will
produce an uninit-value report.

Could ocp_read_word() initialize tmp (or handle the generic_ocp_read()
error)? Or should wait_autoload_done() test RTL8152_INACCESSIBLE
before each read like the old loops did? The former would also cover
other ocp_read_word() callers that run after the device is gone.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
