Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784974;
	b=v+bq3/2Qh7o+9Kt6J+n7ODKXzxMfpegsZMsopTES102UcYDLXG0trnSVmVPVm0V52pHq
	 IJRPA+R8j3drqeaT71DtIcYmAzFF2Ns8SvRg/3jG2fBSZK6SSlrT+UTCQrHPVsiAaj7xl
	 3UPnn1wn8dL1GaVcI5IZNkkHbwahwTuokJNwuFoyOOBpkOCil95uIV+QwnLrPzYUqGhsQ
	 16Qwpy0c/r6eClceTIH7Ic08SL036Cy4jTNY+7BT9JYHsHXd9sIrAc1Zne5htAV94tsMc
	 kdYa+oyAqrfswveojHzMuaV5yDUPL/CpOKxlI3+h4pxYq+0NnJFJhm/Nn95RH1VXVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784974;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CBFdTXLj7cKPgiBQBPJRggsW/sO5lM3jXYikKd3FG1A=;
	b=O72kiRhXmmMPO+mkNYzZ4FYy8H4+M7L/IIZeknYl48O84ArfntkNGpmSD+Udt6dBeUtZ
	 wQ0HXDJPHLq/pa+B96r1UhftXC/YL0ZCu/ThKx5rMDxsO1vEM8D4GrEpzciQteUGgZi+O
	 W/g1J2L0XJSQ0epGOaOomeQTu91Rhu4EXrRE6kpPNgrY4OlEx62kGuonN89iqJpNlP3Go
	 /l1eqJY5YmJjSuPdW0iW/efWtebdzz43PFKlh9YBnZ+c49Jk3NRZgv2MaDx3RG53jwT87
	 txqj2eFKxUQXsDBevNxp9hfp7YaveNvB2g6fXfiVvue7CvaWp4tyysBdfCagUPAsNdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/s6EWLD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9963E606A31A;
	Sun, 20 Dec 2026 16:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/s6EWLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E74CE1F000D9;
	Sun, 20 Dec 2026 16:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784974;
	bh=CBFdTXLj7cKPgiBQBPJRggsW/sO5lM3jXYikKd3FG1A=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Y/s6EWLDKeMma+CcQEbMhgq5vBxP4UF1GGKP+tPT3aaB9AwpnLqq4mFpepCWJW1rn
	 WTV3MRUjlx0BWUsmAMQWKAjtwxgcT2lORW+UeNasQeYTuOdA+6FdBZmGCD032hGUgu
	 b2ubMFy8eI7998/zwmHc4fgoSn871ylCGHUVn0JXIG2sRn/cORVLI5Jon2agXd91E2
	 LGmF3OrL/vf9hTbe2kkTLDUBagr8Q53hHBYCGq5LzMq5YaM4oSvMTLcV3f+R6ahMVH
	 95UWGfequpSSwM4RTauUWgsUB9/TY/E5KShbUM2qQjekLqyEjZjqI3AyvIbKBDR6rs
	 GVuHXmEnkqCxg==
Date: Sun, 20 Dec 2026 08:42:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Chih Kai Hsu <hsu.chih.kai@realtek.com>
Cc: <davem@davemloft.net>, <netdev@vger.kernel.org>, <nic_swsd@realtek.com>,
 <linux-kernel@vger.kernel.org>, <linux-usb@vger.kernel.org>,
 <edumazet@google.com>, <bjorn@mork.no>, <pabeni@redhat.com>,
 <andrew+netdev@lunn.ch>, <mail@birger-koblitz.de>
Subject: Re: [PATCH net-next v12 00/12] r8152: refactor and extend
 RTL8157/8159 support
Message-ID: <20261220084253.259027ec@kernel.org>
In-Reply-To: <20261218053749.45769-1-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 13:37:37 +0800 Chih Kai Hsu wrote:
> RTL8157 and RTL8159 have different init, enable, up/down, hw_phy_cfg,
> and PHY access sequences from RTL8156. This series first fixes the
> up/down, unload, change_mtu and flow control settings that these chips
> shared with RTL8156 but need to be different, then separates the shared
> callbacks by chip generation and adds the missing RTL8157/RTL8159
> functionality: TGPHY register access via phy_read/phy_write pointers in
> struct rtl_ops, and UPS support via r8157_ups_en().

Sorry but this series didn't make it to the tree in time for the 7.5
pull request. Please resend in 3 weeks (after net-next reopens).
-- 
pw-bot: defer
