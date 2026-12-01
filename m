Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107566;
	b=T9YdJBf6diqjb3sBHpRqSSJXHg5bGaPsHb+xP5o7PSFGTSDQH/44RCjMH7C6DuXrllpF
	 4iGmm7MPYULkO1LN70iqg2hQLSlhQrbJqmj7AW7U1w8XvDWNs6HFNoVR9bGDqthD6NU+O
	 8JZ31Ux/zFuaEeiVRLBBNiGXjlkRJIaJ+UMh35IAckZQWPJpeMkwgLSDILMRhTUZGu1In
	 P20Xi8jHmKCBBl8KqzmX1PfH4UNtPN4tkdADvB/8mCOviTQit98LL/Rr5/2NObTo6sQ9P
	 CsLSuim3CrUyPsJqhkt5zL6yaeYsCbtiJ+1imwY7Ym6G+yAQ93GM2xSXNMjyWEEvP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107566;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0dAHOq0BbEqcdV9kKOcJqmmnvb6eN6S1VW8mZgS4C+k=;
	b=JL7Bs08NoQmp7+G1yLfoCWgbgXXmlqHlhCr/z4kJa/YWAES/f1V/Jg7gPQKvkrpLFap8
	 1ETvdO5+MSjrO1J+dx1OPu7d5GnNYCsX9qZjqKuqsARD+cmCvlfHwl02a3ri6ZcMa6jjv
	 lDFXn77i/hEyxpCjZ7H75sOqcWpIem02RYGt9x4GLreoqkpOqpgJ8bE1R0i19ckEOK8C/
	 JRdUCvo5dP3KJ5wxY3ChDbxjsLTsqbaa9iDqvbCXFmI/IWZIokeesFZIFA+7RR08YELS5
	 9xFycrsLXr+uXFr7HksFYVgtzPWiDSfU4uvQLGRzg7CzmRQPAH6ZLQq2knqaoW+PCzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8KK6EFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0EF606A33B;
	Tue,  1 Dec 2026 06:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g8KK6EFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1413E1F0089C;
	Tue,  1 Dec 2026 06:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796107565;
	bh=0dAHOq0BbEqcdV9kKOcJqmmnvb6eN6S1VW8mZgS4C+k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g8KK6EFxgK6M92gxwY9faJa83iG2R4eLMbaRZXZy6VZTwK2VCDM7xfqrn6+N+DIDP
	 kvbfSdMtrlXbR4RCYPZq7fOJjlpuDPR5sS3levETukdClMj1dUHfZ8L9sUC6qrtThI
	 ESIxANFbwaPhrYX3rUAVecentqPANF46DARwLB4hxRnktdJCBc+U67HBALBBxm4mEz
	 SPf+Wi3D9pBwZA2/0KD6NTRChOP/fXHACl0KBs/L9VE35RJevGjo7bnhXZFLOjk1vV
	 WZiXhTTnrqxWzNpSXn9E/6D4Ag60/lhZUfrMKalL8Mq8WrUQCZyDXzvRypcpqT6ewi
	 /6tot4HEtV5QQ==
Subject: Re: [PATCH net-next v10 04/12] r8152: fix flow control for
 RTL8156/RTL8156B/RTL8157/RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Tue, 01 Dec 2026 06:46:04 +0000
Message-ID: <179610756459.3146.11487341417182303879@kernel.org>
In-Reply-To: <20261130063123.2408-5-nic_swsd@realtek.com>
References: <20261130063123.2408-5-nic_swsd@realtek.com>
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

- [Low] Three fixes with different stable targets are packed into one
  patch and one helper, rtl_fc_pause_pkt_en() in drivers/net/usb/r8152.c.

--

r8152: fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159

This patch moves the flow-control setup for RTL8156, RTL8156B, RTL8157
and RTL8159 into a new helper, rtl_fc_pause_pkt_en(). It adds the
missing FC timer and FLOW_CTRL_PATCH_OPT setup for RTL8156A. It also
programs a new PLA_PAUSE_LIMIT register on RTL8157/RTL8159 from
rtl8156_enable(), based on the link speed.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 1517753f843ef..e58b010c734ad 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -5961,6 +5966,105 @@ static void r8152b_enter_oob(struct r8152 *tp)
>  			   RCR_APM | RCR_AM | RCR_AB);
>  }
>  
> +static void rtl_fc_pause_pkt_en(struct r8152 *tp, u16 speed)
> +{
> +	int log2_ratio, ratio;
> +	u16 num_pause_pkts;
> +	u32 ocp_data;
> +
> +	switch (tp->version) {
> +	case RTL_VER_10:
> +	case RTL_VER_11:
> +		ocp_write_word(tp, MCU_TYPE_USB, USB_FC_TIMER,
> +			       CTRL_TIMER_EN | (1000 / 8));
> +
> +		ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_CTRL,
> +				  FLOW_CTRL_PATCH_OPT);
> +
> +		ocp_word_set_bits(tp, MCU_TYPE_USB, USB_FW_TASK, FC_PATCH_TASK);
> +		break;
> +	case RTL_VER_12:
> +	case RTL_VER_13:
> +	case RTL_VER_15:
> +		ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_RCR, SLOT_EN);

[ ... ]

> +	case RTL_VER_16:
> +	case RTL_VER_17:
> +		ocp_word_clr_bits(tp, MCU_TYPE_PLA, PLA_RCR, SLOT_EN);

[ ... ]

> @@ -6404,6 +6508,10 @@ static int rtl8156_enable(struct r8152 *tp)
>  	r8153_set_rx_early_size(tp);
>  
>  	speed = rtl8152_get_speed(tp);
> +
> +	if (tp->version >= RTL_VER_16)
> +		rtl_fc_pause_pkt_en(tp, speed);
> +
>  	rtl_set_ifg(tp, speed);
>  
>  	if (tp->version >= RTL_VER_16)

[ ... ]

> @@ -8490,22 +8598,12 @@ static void r8156_init(struct r8152 *tp)
>  
>  	usb_enable_lpm(tp->udev);
>  
> -	if (tp->version >= RTL_VER_12 && tp->version <= RTL_VER_15) {

[ ... ]

> +	if (tp->version < RTL_VER_16)
> +		rtl_fc_pause_pkt_en(tp, 0);

[Severity: Low]

This isn't a runtime bug, but would stable have an easier time if this
patch were split up?

rtl_fc_pause_pkt_en() combines three separate changes:

  - the RTL8156A (RTL_VER_10/11) FC timer and FLOW_CTRL_PATCH_OPT setup.
    r8156_init() has lacked it since 195aae321c82 ("r8152: support new
    chips").

  - the new PLA_PAUSE_LIMIT and SLOT_EN setup for RTL8157/RTL8159
    (RTL_VER_16/17). These chips only exist after fd3c7d080df5 and
    ad2a55b63b41.

  - an unchanged move of the RTL8156B (RTL_VER_12/13/15) sequence.

Stable trees picked by Fixes: 195aae321c82 don't have RTL_VER_16/17,
PLA_PAUSE_LIMIT, or the RTL_VER_16 handling in rtl8156_enable() that the
new call sits next to. The patch would not apply there. Someone would
have to split out the RTL8156A part by hand.

The RTL8156A fix is just the VER_10/11 case plus the new
rtl_fc_pause_pkt_en(tp, 0) call in r8156_init(). Could that go in its
own patch with Fixes: 195aae321c82? The VER_16/17 pause limit would then
be a separate patch with Fixes: fd3c7d080df5 / ad2a55b63b41. The
refactor into a common helper could come first, or be dropped.

Later patches in this series, such as "r8152: split r8156_init by
generation and factor out wait_autoload_done", keep the combined helper.
So this doesn't seem to be resolved later in the series.

Also, the subject says:

  r8152: fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159

The commit message says the VER_12/13/15 sequence is "moved here
unchanged", so no RTL8156B behavior seems to change. Should RTL8156B be
removed from the subject?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130063123.2408-1-nic_swsd%40realtek.com
