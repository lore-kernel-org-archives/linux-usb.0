Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664299;
	b=sYW+O2e5x8IyD9IjroDamAcAExwieWJNxYdddi+j2OsZZtB+K0Cy+KIKVBSL8PF76prl
	 CP5APvus3ETqoMGiCifR9ev0t49xA/f8hLZkSulqXFMojWLVS4b/1SZgA9vnHAfno+vew
	 oSUuz8t0UnaKZZptp6WBchHpowksdSs2GOQo9fsECl25AMtOO6Ztzshqe84GsOEqLKUnV
	 UdycZfMnKwTYFUSZEoGKV95JatrvluG3UUClnrQXIarChPrDBF9imHN7GzUPqjRBrbRwI
	 ZGxh6ip+PR0Dw7dWZWRrs2JzcxCjQ9zlioPinmNidqsYa6jptMRBLY9G9An4UMnBrFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EBBqZCaGCWzMQDqlNyCpL00lqN3nN4WCHKcjjO2Uydw=;
	b=W9GwJJOuxRtgvhh/s/JPXsbYSa3PINZAI1pv1DYjlrseJRnGTlC89ufRjCNKcDSdIHql
	 R777qn4tJhgWunVjQUN40+fEOGc75ai77pcm+71gvkLg/x9LklMh3iSXO0GrmB8a66Ewx
	 dzR8y5QemVyehIK5jYgZSObbQaqpP8yXwEBGID3XEeg6dH6WZ7kBJFaVO3lG/Mx35PLfZ
	 E4BKqDeItg5k3vGVQikFC9yBi7j6QsWhP5IQvLMg3Ro3C1XhV1LkSz8EbIyiIm+wiUiUg
	 VMCisauQrWeZ5w8mcEXyvIiw9YS80vkK3ANifrphnsW7ZXyEmeHlC1BAjEB/SlHz5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbvEElKK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE46A606A326;
	Mon,  7 Dec 2026 17:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbvEElKK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E08E1F00936;
	Mon,  7 Dec 2026 17:24:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664299;
	bh=EBBqZCaGCWzMQDqlNyCpL00lqN3nN4WCHKcjjO2Uydw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KbvEElKKsHCp9QE/1+u0+lxReO7cjnlVQbz2OZhCtcvSMrSlk7ZD4TOL9iYgIj/9p
	 p+Hic/t+CIDjCykp+aB7FodDC1H7K6dUHVYkUz2enQFiNp0w8iwm8UQAY6z1V3MadO
	 +eiOaJL/qbbMdbkh+RI9vketBCbtG7ZP3bunhbU34EvuTeRm+BZbSLfF3jcAL0iSzi
	 tT6yRFvNFNsiZY3/ijcDj23qj2SYdXj+Djlwsr2hngdTVVUI3YX3pyNscynEodv+0r
	 DTPylQZI0Bac4UYS1v4L5GibBRsAG2jK6F2bRALiFhqqAzgmonfLWqNSm2lOa+Wx5B
	 Ur2xGkRjpTaLA==
Date: Mon, 7 Dec 2026 11:24:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Han Gao <rabenda.cn@gmail.com>, linux-kernel@vger.kernel.org,
	Matthias Kaehlcke <mka@chromium.org>,
	Anand Moon <linux.amoon@gmail.com>, Icenowy Zheng <uwu@icenowy.me>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: usb: vialab,vl817: derive subnodes from
 usb-hub.yaml
Message-ID: <179666429642.1248195.5530930746130036652.robh@kernel.org>
References: <20261126-vl817-uneval-prop-v2-1-9640b58d37db@iscas.ac.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126-vl817-uneval-prop-v2-1-9640b58d37db@iscas.ac.cn>


On Thu, 26 Nov 2026 16:26:58 +0800, Icenowy Zheng wrote:
> Currently the binding for VL817, a USB hub chip, doesn't allow either
> OF graph ports or attached devices to exist as subnodes.
> 
> Change the parent schema to usb-hub.yaml and set unevaluatedProperties
> to false (instead of additionalProperties) to allow subnodes defined in
> the hub schema, including OF graph ports and pattern-matched downstream
> devices.
> 
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---
> Changes in v2:
> - Stop to deduplicate properties from usb-*.yaml.
> - Squash the remaining 2 patches into one.
> - Link to v1: https://patch.msgid.link/20261124-vl817-uneval-prop-v1-0-137c093fb300@iscas.ac.cn
> ---
>  Documentation/devicetree/bindings/usb/vialab,vl817.yaml | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

