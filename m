Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489770;
	b=GXpp9K14JYAuEiL8tJ1KDQ2GrS5o8qbAxIOgdK5ZWbtaMjf4cJI/6CVe2xRgKhkHl8AW
	 SxfkMeil1+V99WVfKKfkT0tKkjSif9SfN0JNKIFYtnYAT9nEHGhokXxs/lQECv87SSdb8
	 JOSdF9FWvRuMurlVfleFA4hd/EdWzsMPXq7QdlGZ7AZsYVFD+TDoNUvgjjHEfL89w/O1a
	 u5t1HuheQxeYMNwp13CPDrJ8pLJ00abAqNUl7XT1zsbmZEssYjIuya0MqGfhcEARVV7px
	 5vtw06TMqg29jW82Jnz22qQcDk4uKOX/OWdDZHnTSu0vx0zZnv0kECpWJR0IKWiKGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Igr2rAhb+htnLrcoBdF4KArXINEKx8ei6roHI9CGLMw=;
	b=Z77QZXuBGsXCEPFBHmnYxEqEZ3MBbfgJrUNrn/41J6pgzLH+U9Ugi9QX9nQ9t1aSmmM/
	 sNnb1weWTEfMquQgwkagLAxPDfFZ3TKP9X9egzq+8EDbby4hfyfJV/m18vnmtuv7SMa5u
	 bdtjz9wzEqo1XYdZFZRImLMbHTJiuU3RJ65ICasI2d3GIW4l5jg3QXRZfDqB9q7fGrrbH
	 V8vTPnC8w79aJILoa0bQ3/+DmsDsGZe7fFAlBpfTlzIojGITjAKJke8tvvCmX6l/fXS6c
	 5jiBAFPYOQ96L7WBVuopkJ4pK8H6uN9ZJM2ohKfMP9d166caf7rTdUbDL1YlVfODbFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9ejgWHS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49423606A326
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 06:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9ejgWHS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53331F01564;
	Thu, 17 Dec 2026 06:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489769;
	bh=Igr2rAhb+htnLrcoBdF4KArXINEKx8ei6roHI9CGLMw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h9ejgWHSm2vvXzTrNcovHcuKEf7zdTwn8nujwuvjx8wUVTiFLgicU5D+u7QCwQhhT
	 aPg7h1sB5UsGMRJxgsrFwQFFqvjBCP9sgW7weyghoX2kXMLFVWuf9k4XFVv5Pvh5l7
	 2QGJJT1sj65E0hLONbXJe5k8bHNKDiUwqmXNtXd3ss4oxKhrQFlfD5rrbKYyF9gElh
	 VdcrZald7G00GNK+ga1XzQ2rmwW5fw0ZMOwEV8C9TJQvxcolUpcLuCUilnJ0zwuhbE
	 Q4YAW+MtWR4VP6WbiLqQ674XRqnYNt4jbY6sYare6KQEYbUY0ZvrUvddGipiQdvhK3
	 Ojvkuu+5GlCPQ==
Message-ID: <sashiko-outbox-274615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: typec: ucsi: Handle composite error masks
 and retry -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217062650.2954177-1-madhavadas@google.com>
References: <20261217062650.2954177-1-madhavadas@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:42:49 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: ucsi: Retry partner tasks on -ECOMM"): 3
  potential issues (3 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217062650.2954=
177-1-madhavadas@google.com
