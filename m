Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071928;
	b=An4HiE7Z9l9s0RnYCsszpe7avQc5QKjk8zoBAEJ2gr5GV2zs2Ydtgfpz5xrH/i0Lx3DU
	 Aq+iVGWgnOLbULCKg5xxjhMoPPqdU9AOaIhwASpOxqiImXdjpijrjqRrSyQLCR8+T1o3W
	 Kzd6LItYOiA72tWYQe4hNN+iPFbc1L6p6Y8hI15kRH8EuXZpntlpUEgppDiHVSkdj2aaE
	 /1kno+MH15Q0T8trHA7+bUzVsiWj6SEJZ6zy80YT88kuJQ0a5wajE402GDPKAmcDdv6Tr
	 vlUf6Trkaz5sHgMCfelSutD2qvbwVyjJA6igtscQl2GQAMt1NY1mOlM8GHWQuDRBPdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
	b=Z4sK+gQPlRsehcH2/m84HMv7fe1urEgzs1p6H1R1YsIymOKGOwb8kK6KxL8wlyK6EopH
	 8OuvTeS2E/xcusTovT7xIv364vQHhWQydq2JM+f3zgVNy8Aeq7Bz3U9AyAgsapmapuq/b
	 +Mz9be+zwOUJHyQnz+WBnHf73wiPqai2UO130DtIhFnh4AxMXQIR+P5DHOuSVOr7ihCSl
	 DWPIWKXRWhwo/zCHQsfIgl2/t06RBKv9RB1mFgCSPa8wz8yeFK4c9S6q5Fqqv932Mtg79
	 MEvgOv6wH87q527mTVTBFlgtFUPPgWdZRII7VG+r90XBgHThkFtf7CR8xV9EIr0xUjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BF2606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LomOuyJt
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so9699845e9.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071926; x=1797676726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=LomOuyJth/Yd+6M65xxc/dEcqqn59g3Bs+EFEWvNVShTDCCt9JFK7IZeRFP0jW34yh
         j5y7ADT8ch1O4LZ2TqqHEs2ysFxXy9Mj3idZN/wVhVBjcjg+rtJ5dhRu4ZHv56QEHmNS
         iWjDQb/xJDYYVOKdprf6qvOlvMEcBAgvrcp5p/8mTojPLTXS1VbBWm7CTIILRMSZLiIQ
         0RMxW4YXkXOQl3aCMXU+FYZY4bdpqBvWQ4imZgbRRgaRmGS/tQ4IK13QAW0GgSSScG1X
         CQdiZaXUn0C/R66HVxF8/Dinh9Q6AlV4mwAHx5cD/BqlryZTbWkoserBwmksCPX4/L7l
         3TEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071926; x=1797676726;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PdSxIF/3kps2dtPskb+92mnuRQZYNeGg9lPmBPHytdQ=;
        b=clrIsxeytl2y5n8iDeDSQCVkMGE557ZBFSmnhiTsiU8uH8gf4Yh4F9WLH3H83jL54Q
         43LPmg+FDgbr1s35PXSoqyy6tKp/i8Rx41Ew6KeOTbuqm/9n/y1a/eQfTjQOZ+6mX9Rv
         B0odSxZKR0/hWZtBrbimYmMT08YlQuD+v7IOjPcJ9bWh8fJ2r1LI5FBKmr/jwubtUpUP
         31NmdAx6DT5z+YODwEfLACDMk5P+KYdwp4H1mstn2AeyKFDM46fIQN9rdg3OaYjASQ/R
         hbGU/wYGGMDmvzS9ZclWiMLbC+hYgX9YGvhhCaMJMC93mMfQYxM3eUg/hVp7r7kjAyWD
         qX2Q==
X-Forwarded-Encrypted: i=1; AL+hErE2Yo8GEZ8OxBBex/XZ7bVZy3xmd16FQDGYUYBWX2ek2AlELyhyQ3eW48TNGItxXfKM3YfYwu/do2E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mITjiT1DA7+JDs8ipGINKeXaHHjg5k407mINYEV8TFFaUMODF
	obujJ6jMHR9FYgckcdT26LBc269fRpEt68ZvHbtsfA+gB/E9/1f1LeZlM2/V1FXJldM=
X-Gm-Gg: AZFdTZe2k00A4pIWKPTYf9OreLJLRP2gd1h6Igce5q4DZAD8ZMIAGuXqC7YOJLXiPA+
	bzSYe0uuMXhztkiow+MrL1gw0S9BXRSj3ufGVDD9nSYC4D8wwA7ryxHxJ82AQEtwgf4jJOAxZrM
	JNzVtTF18l7fYbvTSXs5NQtZ6bcy2wTI8RiJc0bm6WZ+incYFKEmZthdYUmEdoC9lzZlb1PMt1V
	Hs500AAspF32bDChIcbh58AL3ZO1Co1/MjJsoiM3qk9qKgi01bdumC+TZAdNTfwkCFGBS+A91uA
	D8o+LH3v6PtjJudQPlQCOiihEmPYC5OkEN+TQRav4dAovfgXw4hhNMaZeHcKzHlDdJAyfGIKhta
	kaylkGsPc3m1jjYSaA8QULhd1McyxNWOfBK7qcvpnlcMOIcKBnbw1v8v1fYISsfiDfwanQzpknp
	d1WnCknLg8txAtzM76i96hC9ehVD5yWl7qIVvPMsFHVijIJMxGwuhPbZi84dbiAeaGOwTR8P8Ej
	/R0TLO6jTqqJEfeQHVxf8fJIxKvvYRzQgGEHFyX7HqAazmAZlf4RCHY3b0RA+5yenjNJ+j6rIMM
	yaMCIW7PkMw5wSWMeQgPPqbJs36nnVerm6oETb21xLemTqSX2DcV1Bn4/qqmvtp6OsBHP0YCvel
	S7gOB325PpVILmjoezU2Su6fRgbPlIg==
X-Received: by 2002:a05:600c:620f:b0:4bc:26be:ea23 with SMTP id 5b1f17b1804b1-4bc368cb117mr13065495e9.24.1797071925808;
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm31973415e9.9.2026.12.12.02.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:45 -0800 (PST)
Message-ID: <a70cbc48-46e5-4211-8e29-c7dfa6724c51@linaro.org>
Date: Sat, 12 Dec 2026 11:38:44 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB
 ports
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-7-tanure@linux.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261212103055.170862-7-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> None of the USB ports of the Khadas VIM4 work. The USB controllers are
> not enabled on this board, and the switch that feeds 5V to the two
> type-A sockets is never turned on, so a plugged device gets no power.
> 
> The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
> and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
> be a device, which is not supported yet. The board takes its power from
> that port and does not supply 5V on it, so a device there needs a
> powered hub.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> index 91f81f7949bf..31868a1b4d4f 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
> @@ -475,6 +475,20 @@ &uart_a {
>   	clock-names = "xtal", "pclk", "baud";
>   };
>   
> +&usb0 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb1 {
> +	dr_mode = "host";
> +	status = "okay";
> +};
> +
> +&usb2_phy0 {
> +	phy-supply = <&vcc5v0_usb>;
> +};
> +
>   &vpu_thermal {
>   	trips {
>   		vpu_active: vpu-active {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil
