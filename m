Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617031;
	b=Tr8SnWxzzWqCJDwwBKHjGD0J5kpkRk596uZIUCfDAr8YXijqGfvEO9RQJnXc8IBXlA9Y
	 PR7Hze8+lXKQ0iY5Ye+y+PeUtDgWNEQKYEfbkLWvQxbq3YeRDRWu41xTeODrYK3HVkMv+
	 dUMWGtvDVPVyL+XUIyQjc9d5duR9+L3CEYAkhBYKwRdcg3qGwBYtaGOlgzWghOqfB9vJG
	 dLJ5idpE6qFsFysnDsmMB+Kk+gr80q2zMaRoNpX6FSnDFA8VyAMHe2cDUigWLdPs40ElU
	 9JGmhH+0tJcYYXRXfurBvpeBmzQxzHIHghGTTVZEoTVam1pmjSuV/kdv5Wx8Ig86u6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617031;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fFaOV3nCvcZtwTZDwD4U+p19UYGs8cNisjIAC0UE4I0=;
	b=n+1jTS/sMG7akOvpdlwQ9kOTkL54j4+LDDV5Fil3NFrC8V7RPSGEA9WdLLha7Qt8uiSx
	 VcrXf2XZCT/7pfjy+2k3nAUxVvQdhpaCfD3gEivKQ7RR0nenlfhyU/zCGgVx9pA9p/nCb
	 tCpBHO6PDgrfilLstwSQUWfiNeUPTm3Il9o5urJsg3860JKfUsSLzlgWVf4+m3pejgQDl
	 eAzp2XNYJww4sB57VkGq6xXN5cge2PX/D05kb8hR42cQ5P4KMKHhU5OylDj+jlvz+PQAR
	 lMTC06Zr5Zj8Ir0Iav1vhMGSbqyoglwU1MNJ08PUEsEHX92EwYFOOwC9Dcp9v3KH68g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfaL1Uyh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8001A606A31D;
	Mon,  7 Dec 2026 04:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfaL1Uyh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB501F0093B;
	Mon,  7 Dec 2026 04:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617030;
	bh=fFaOV3nCvcZtwTZDwD4U+p19UYGs8cNisjIAC0UE4I0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lfaL1UyhQ4i3zRxUwv8EVa/YQDi8uYwRM4vEOvcX9jh9y9ynrNymbAH7r5BcxWu1t
	 HN+pT61Q6af8gH5z2MRR3v3ncqzP/MiiBMvjZisReRzyNTtaR1dxutUQdHVH0aFiQi
	 VOGT5IFZ7Om4Kn7jzyUBD3ugv6QW5CN9KAwGAUEVY/DMK2oiZA1Hw5EFOI3SB0kNfg
	 JgaPlrcaY9H2DaXOcjKWS88A+LViJKffGQdIL93CfJCNoD1nFGIsO0k8borZlQ5dRy
	 7GM8kXaRoBOCFZ5b70NLucjEh2gm9ovlZjVr1d/l2sUFs5AePg7cH4C+cmTfUqj18V
	 cNDiTqxuc00kA==
Date: Mon, 7 Dec 2026 05:17:07 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Amber Kao <ite_pd@ite.com.tw>
Cc: Amber Kao <amber.kao@ite.com.tw>, Jeson Yang <jeson.yang@ite.com.tw>, 
	Yaode Fang <Yaode.Fang@ite.com.tw>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] dt-bindings: usb: ite,it8851: Add Amber Kao as
 maintainer
Message-ID: <20261207-bouncy-prodigious-lynx-fd5661@quoll>
References: <20261204-ucsi-itepd-it527x-v4-0-0aa4ee23c790@ite.com.tw>
 <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204-ucsi-itepd-it527x-v4-3-0aa4ee23c790@ite.com.tw>

On Fri, Dec 04, 2026 at 02:46:27PM +0800, Amber Kao wrote:
> Amber Kao maintains the ITE Type-C PD controller support together with
> Jeson Yang. Add her to the maintainers of the binding.
> 
> Signed-off-by: Amber Kao <ite_pd@ite.com.tw>
> ---
>  Documentation/devicetree/bindings/usb/ite,it8851.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/usb/ite,it8851.yaml b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> index 91e9e1824b07..370d6f7dced3 100644
> --- a/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> +++ b/Documentation/devicetree/bindings/usb/ite,it8851.yaml
> @@ -8,6 +8,7 @@ title: ITE USB Type-C Power Delivery Controllers
>  
>  maintainers:
>    - Jeson Yang <jeson.yang@ite.com.tw>
> +  - Amber Kao <ite_pd@ite.com.tw>

Odd email. Do you really have named inbox amber.kao and ite_pd? Why not
using the first here?

Best regards,
Krzysztof

