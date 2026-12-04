Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392367;
	b=5ovl2mon9m5D1frgeQySTyUJFgZlkgG3TUOVq+3ju06GQM2lLzoKv5w+RU2n1enB00MA
	 i20ctHMatx+WRK27KQAQPioGjzVUeHrBuF4Gkd0aWHU9+y6nx4G1theEs8kdhuL/nmFC7
	 259veixoeGGohaG41UQimF0ybUXKUXMBJicRAbo4K4hYi2MZ/Irk5NimzjgLyGlc2/gJE
	 vy5dQzrWXceZ6LfXbjonhBu0B6Kfa1zGO1WGfPss3Pr3tucROw2N1jcK+8DrM9R+/Ijwu
	 Ef6SfmsiG7DGOGjtXRJ9M9UjSfvgX1tPuAikjQmPIcquiZC/DIrO3u07OlLxhSCZaZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392367;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E5X518geCpkHMh4shRYar56wA2G16MgSjM9MkZmxyNg=;
	b=hT/6U4DI5nmel4ky+Cm8EX2S+u0PHA8k/R1ut4SQpSZXyFtey5iOYJ7Q7x0IU2N72N0T
	 +uKGV0VJcrqqmknfO49kW11eYKkHM5mW0mk2FKeXjGq9iPbuMU9u+sjB7ysY28p3XwDfQ
	 w+Vw1Wrcxb9ftwh+D+20i/OdR60HT5ZQeriLtMq+qf/Hffa/E0A8osp2tx6IOVULAEQYU
	 u0n40s0QRYfU0Jhk500MWdRXeGgEzW6FFD9KkNffycH3F/708h67cJdEohuJi+Qvgd4+y
	 1evcLnnQ21PQPJRvL8Xye+761Bh0iaCv2qkW/yx+vcNudvRANV9YtMKnSYFNbaEGXgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYr78cXO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94AAA606A32C;
	Fri,  4 Dec 2026 13:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYr78cXO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22461F000CE;
	Fri,  4 Dec 2026 13:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392367;
	bh=E5X518geCpkHMh4shRYar56wA2G16MgSjM9MkZmxyNg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LYr78cXOw3VUi3RyA3zKdU1tAJfUAnm3mbRH5I1ufD0aNwS09IYyINb2arGCAiK9V
	 TUuqCK5TFudcjrlx8PAqLpZ+7pCeCoU1UNcYh8vkgyIx//fLYadIVxr5qN9vrjUSef
	 9c+BBv9TbVgKsuF4FvzQOqKAk0vPtUdMbrqnr4LjXC0VxTGfqX9onBMKFpnDEY2qD8
	 mtSxQNmgBmHa2E9HJkMzoH6CCt+zZjGa7xeaVGCx4pjL6H4iTF+oA6yN9QZ/g8jNlJ
	 CLR81XlJfxn8iEFMlAbRDIh2xKp8+p3f3r1r6GUGJerNmWfbyAtXfF0jB36XN2gd8H
	 yD/arwGdDFX7w==
Date: Fri, 4 Dec 2026 07:52:45 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: Wayne Chang <waynec@nvidia.com>, linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v3 3/4] dt-bindings: usb: cypress,cypd4226: Add
 orientation-gpios property
Message-ID: <179639236482.2775826.3068245091066512409.robh@kernel.org>
References: <20261124-ucsi-ccg-cc-orientation-v3-0-73cd114e5393@oss.qualcomm.com>
 <20261124-ucsi-ccg-cc-orientation-v3-3-73cd114e5393@oss.qualcomm.com>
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
In-Reply-To: <20261124-ucsi-ccg-cc-orientation-v3-3-73cd114e5393@oss.qualcomm.com>


On Tue, 24 Nov 2026 14:23:07 +0530, Akash Kumar wrote:
> Add the optional orientation-gpios property, used to sense the CC
> orientation of each Type-C connector on boards where the CCGx chip
> has no HPI register exposing CC polarity. Entries are ordered by
> connector number; an entry may be left as <0> for connectors with no
> sense line.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

