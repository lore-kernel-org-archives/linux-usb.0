Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071919;
	b=Nokovna1OqYbMqGl1n8DFbN6/2RQhs+/js/Sb7AYHwUM0vo5NKdc/FJO4Cm79eLxlwji
	 mALjACoRiGdmRA7e/ZzlDAEvyNxSOzq61tvTv4waJ2g+zOUU5y49AKBU/V38TGLiwkHWN
	 x+X0AY/VaHdTC2TaDd5MqykkzIz4YtLPKTZn62jyrIV7TbUtgPtiWWWqV+rNYUwMVzxNh
	 QZ9yWrC453GCvObKkFxnYxQUE2mE5SRBY/IBhvyecDu5sCAijmsNrI4QyWhPpC6t+UPiZ
	 PirOzlNDZQDqMUTRwrDt9aTmsvH6N75M9ZNg6bf5eWWgBfjP7W6sPNB8YN0CmRNbt1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=;
	b=cocjtp6CoKdJoQqN8Z293lTZOp8QvbuO/FZFgbGQSlhpVW4/loQgFNRuzXvLExTiXUY1
	 wC+dImDTLRjlXekgCyCUhrzSGIlfkb9uDc1HToiL2WMFJxRXncZqYjbVrDy5YRQBotC26
	 JDFlf8dmn2Vm8wiKyQNm+v8CxtlgiJ6eXK0Np++Ogv7/oP72oxDGxeQZMbd6i60IdzNUM
	 7AsJrt64zE2ZI5idDJEPXI5IYtYWi0Pzfe6USPDx8geMlNlVpeHhEEd9pa2mvmhQJ/jTC
	 EC0SIHSYhailsTcitIKqQS5EV41EDsxuQ3mhuJn9jW9T6+LyGTgwQq78RvCz45ArAsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=emCL6RqN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18DC6606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 10:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=emCL6RqN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17718835e9.1
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 02:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071917; x=1797676717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=;
        b=emCL6RqNzm/bByDA/xR80aKxpPfOBSNZYvvh325jekj9kBegc/bvbDtWhA0bAjQ1lg
         4Zea3C7RDTr8lrnz3rbqKBR6yX74ri32wiZ+FogUEnFuR6M448JaITDLS6KghIJrxxb3
         wzEATB490LBfupxqT3+VBb7wQ2pLIh6yWGEQHSpurlfk96c+wWmdfSAFe15Gau3IcrP3
         WrRqALe+YHoJ69Wtp8kNpgWht3IKlu1UEANp/0wNPc+H9ra4NaWmbt3S7stwHTdhlGAn
         gbw09qC/A6GRFVO7gD5PumfupGhVh5cdtGc/Fjs+mYsMSyv8n28MLTLydlli9vNA+B+s
         MsUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071917; x=1797676717;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrzxrMli9MqHWWOnlxIMwADX4Cy46LE3zjc1x1f9nRU=;
        b=Trq0FJCBU/z/8LIbE/qdamk7JKyzLd3FC/vInmXSmIunG7GFo8k/EUzQcHy5i8VlMp
         eR/qQGd+mhgtx5sR5Yn0V3YBF0Lrg+Nj8b+mvbbrek03t1Z05i7WZ6oJ7cerdATk9DkD
         1frlg4FjUtXrXeSKSuaP6k3/RUMjnfHUHSIwlhmO/JkOauacuBxYfvwYp3nLfCpeDvYj
         QZVTAPxmRKBmwupzaOpNsx+KxlVI8M/W8jI8kmLgrobCjC3zacYyFhIos8l4xajghJlR
         4XNrQABm6ZH2OaCC49KsvjbZqmPVv7qBDoZiVVJv4StO1wTWwRRUa3V2fK/yZULLmRCJ
         f2EQ==
X-Forwarded-Encrypted: i=1; AL+hErEE2TuOgDr231DrFaN1bbPbr8Yfn9p8skULKz5TvdY2SKSBxAlxfQNIJDd02iEsg0TwKHEASG+AkJA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8B9zwWXk9hIBZ5rciMgpEeiL2jVf5Hc85f8g2Xm/64ntQE/qjP
	l4WpwwNPzz5UlzzN6DtwfWw/xdM1ucy0eEGVFr25wP5JAJml9QKya7zo+zj7R1KKx5s=
X-Gm-Gg: AZFdTZfggPrw3I+6jzI0qN2TFIU0RRtIDXZWKaOdTv+J1H5J0k2qNBCAmV/Xz7gy8He
	lj7lOfCm7OhefU/dVl3kyHwVzomlEpWjE7k0l//6deJkZ8xCLQctDesqYg9eMyd9cxRAOgdiErt
	Fk0TZYsERx20jK5JCJMBjgnpoXvXuaVgn8K88E4DVTFacBWFqxMEhSuKZOzHO4fOODs9GS/OB/z
	QPjmYxBDT6o6Y630HzYuO8WlFOHchMgwFo2dlR4VQg9dXc8MzrjkZZjJx9tSvQqYyPtxgdMhH4K
	nASxnp3Cod0Bd9OoUAcbMteIj99jJZo7nQbpz0rJU5cv/EU9n71vWSs+UQNzqWlUO5f4xIsEHpS
	L0mAlB23aqGrw0PbwRMMzDCufF1oG2Sj4QXMSYB6wW/XYLvqTb0KFbjidpapeeCqT20kRwGZeCS
	lEcI9srsDrChpnbd/bAckNltneo1q0kyhB7yvZd5HdAn/iChsYprDkPcg84HJoFqnlHC+x14Zqw
	4d3qHiVR7NG1K/F9hx+LtyAwmv2O/zFVe1j2mwZfGJWuYQIMQaTeAopKpH0t1nGh0BmPaP3lzsl
	PpPNq/KzbUGsUpNzNeFpTsG9Geyuy2gtEMJxFnUoqsvjtGoPnh/4atcY15XrVYZzoomGdqRgn9X
	R/pvDOb/2XbUlQMxFEj0VER7aTA/JzQ==
X-Received: by 2002:a05:600d:82c5:b0:4bb:e751:e04d with SMTP id 5b1f17b1804b1-4bc36887537mr16348535e9.13.1797071917384;
        Sat, 12 Dec 2026 02:38:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm151248885e9.1.2026.12.12.02.38.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:38:37 -0800 (PST)
Message-ID: <b364fa0b-2360-4d98-a073-0c4c71947621@linaro.org>
Date: Sat, 12 Dec 2026 11:38:35 +0100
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
Subject: Re: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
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
 <20261212103055.170862-6-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-6-tanure@linux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/26 11:30, Lucas Tanure wrote:
> The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
> ports are not described, so no T7 board can use USB.
> 
> The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
> speed; usb1 has no USB 3 port. USB 2 link power management stays off,
> as in the vendor kernel. The nodes stay disabled because the board
> decides which ports are wired and how they are powered.


Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
>   1 file changed, 48 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..28c98ce13526 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -247,6 +247,32 @@ soc {
>   		#size-cells = <2>;
>   		ranges;
>   
> +		usb1: usb@fdd00000 {
> +			compatible = "amlogic,t7-usb";
> +			reg = <0x0 0xfdd00000 0x0 0x8000>;
> +			clocks = <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
> +			phys = <&usb2_phy1>;
> +			phy-names = "usb2-phy";
> +			usb2-lpm-disable;
> +			status = "disabled";
> +		};
> +
> +		usb0: usb@fde00000 {
> +			compatible = "amlogic,t7-usb";
> +			reg = <0x0 0xfde00000 0x0 0x8000>;
> +			clocks = <&clkc_periphs CLKID_SYS_USB>;
> +			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
> +			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
> +			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
> +			phys = <&usb2_phy0>;
> +			phy-names = "usb2-phy";
> +			usb2-lpm-disable;
> +			status = "disabled";
> +		};
> +
>   		gic: interrupt-controller@fff01000 {
>   			compatible = "arm,gic-400";
>   			#interrupt-cells = <3>;
> @@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
>   					<10 11 12 13 14 15 16 17 18 19 20 21>;
>   			};
>   
> +			usb2_phy0: phy@3c000 {
> +				compatible = "amlogic,t7-usb2-phy";
> +				reg = <0x0 0x3c000 0x0 0x2000>,
> +				      <0x0 0x3a000 0x0 0x20>;
> +				clocks = <&xtal>;
> +				clock-names = "xtal";
> +				resets = <&reset RESET_U2PHY20>;
> +				reset-names = "phy";
> +				#phy-cells = <0>;
> +			};
> +
> +			usb2_phy1: phy@3e000 {
> +				compatible = "amlogic,t7-usb2-phy";
> +				reg = <0x0 0x3e000 0x0 0x2000>,
> +				      <0x0 0x3a020 0x0 0x20>;
> +				clocks = <&xtal>;
> +				clock-names = "xtal";
> +				resets = <&reset RESET_U2PHY21>;
> +				reset-names = "phy";
> +				#phy-cells = <0>;
> +			};
> +
>   			uart_a: serial@78000 {
>   				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
>   				reg = <0x0 0x78000 0x0 0x18>;

