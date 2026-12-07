Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685773;
	b=MQb7QW8gavYF7ET291bqTqX0rpBsmiuyWlbomMzhJOv8/w3rKFgHA835dGWgBe4qzrwJ
	 wOfp4Afo86IAMuumiHIDia+/Mu9/QgCW51S/ErqPochzx2RvtpzDJh6iHN+FkLviXUzZ+
	 ceUADTJClZlXZ7ziA+dLfmFQc+HVJ5v2X/GsQ5sTY5m4BTb2WFtklnF4LUzt9yXN1vwa9
	 vCeUIzbOkpJDQnuvepQ+tK+qN5y8MR2m5w8+wMoUsWxsXZU7JXUEgdcZBwJV0hc3RsHRV
	 4hK3Mo5DqyDdvgF5bHVUix5I2PmEXgyrbP8Sn1dW0RW1M66Xr8pxf0usDq1unRmao9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685773;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UMB4munrYgLRy97lfZW4IPj8Vp7CW473I0bFPv4WLD8=;
	b=hvtv/XvQ0UzTaZpfFc3QMjBEg4I2wpoyApQWTFuLLl7rFSnm9BQ/L8kBDUplBYMv9MVl
	 iI20etBxweo5JkVHQvuNduzvA/4GMzylVSJxK0h8VYjB9ge8+CfCmSg5TxiCNsSYaIpTT
	 xZkYfw59TMh+r1nXA5cNRz2BzViSQ5HoN+4qB6Zdq+LUvC6Xom87RkpVkZsF/dpvLzyaP
	 fIC7uTMx6UcJM/fRwzPpfld0uCybNctR4eQYRSeeVJk2k0HJxs3A4Pu5x4hU8lf0B1IlM
	 GnFSinQ89pzLws37SENCsWmcl+uE032HQ9tEiHxAoknHVT7uf3MYNu9LfNFvRujRe2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QMKVocVd;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D34606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 23:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D34606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QMKVocVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=UMB4munrYgLRy97lfZW4IPj8Vp7CW473I0bFPv4WLD8=; b=QMKVocVdtGpW1F7BRGB0dbFZRN
	BwEpbr15DPwYuYKEUUwRzzX2OnCRvCLqI92GajqsLjmYWNiDj36JA6F/NWktSggpTHWSlOeplqzYf
	iBpZkNAGrnjmuDmFLtuC1umvynQa2FCBhSXsuPCf6jgnFvBuvsv+Qc8yRLvW1zC+B5xj+oNdnXvtp
	j5kE2Dm4PKgl7j0Ox+0HG8EilgEUnfVlI3E0Xbu9cjBLpg6pi6DmsldLtc57irPqGyS+CFDMEr62g
	f7yFYLZdgKeBUARiS4bJUXGMK2RrkHYNXc3paqDcdx+JOQh6BzEf7OuqQkaT+ieeWkn8FXZTIHQWE
	a4WV+f3Q==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xai2m-00000007jCd-1SBQ;
	Mon, 07 Dec 2026 23:22:52 +0000
Message-ID: <8386cf2b-9ee1-4caa-b233-99634b2b588c@infradead.org>
Date: Mon, 7 Dec 2026 15:22:51 -0800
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
Subject: Re: [PATCH] usb: dwc3: Add description for skip-phy-init property
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
 Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
References: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <20261208-fix-kernel-doc-v1-1-01f96697ef63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 1:41 PM, Krishna Kurapati wrote:
> Commit [1] introduced skip_phy_init property but missed adding description
> for the same. Document the property.
> 
> [1]: https://lore.kernel.org/all/20260914-xhci-skip-phy-init-v1-1-9c46b31a5a39@oss.qualcomm.com/
> 
> Fixes: faa15cd73bf1 ("usb: dwc3: qcom: Add support to skip phy management by USB core")
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>

Thanks.

> ---
>  drivers/usb/dwc3/core.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
> index 294d2736cd28..35052ed371bd 100644
> --- a/drivers/usb/dwc3/core.h
> +++ b/drivers/usb/dwc3/core.h
> @@ -1192,6 +1192,7 @@ struct dwc3_glue_ops {
>   *		  before PM suspend.
>   * @xhci_power_lost: the core was powered off for system suspend; xHCI
>   *		     must not try to restore its state on resume
> + * @skip_phy_init: set to skip phy management by xHCI stack
>   * @imod_interval: set the interrupt moderation interval in 250ns
>   *			increments or 0 to disable.
>   * @max_cfg_eps: current max number of IN eps used across all USB configs.
> 
> ---
> base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
> change-id: 20261208-fix-kernel-doc-2b48de287bf9
> 
> Best regards,
> --  
> Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> 

-- 
~Randy
