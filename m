Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876097;
	b=1uWvN67GojjkgJf7+YkfzQJgtd7UqonJ0DYIjLcNBYolrj3EivHQ4SvyP2bZ0BsFMyHq
	 9EMxnntVWL082SHcy1kmNLlD2wEqvU/s8U3RzlZ8FV2qlbnY8wuWrY63cMrUNpYLtNAp3
	 l/A8ZKxAqrlT3QZGoBqO25HTi9QYvvRnAOlgzCP58G/qcjqOo+2bFPWc8F63+luLnbr4M
	 1tHqi0NYszluvVpvnYfOKRkC02j4Oe8wr9tpl381oAk+LRorX6xZxiJMP5+FoIw87evRk
	 8tDGQEXzaCZwmhcYtF6K9k6U6mw79DT1EJgv1zg0U287LY2rfHSNJIAw386KGK/qdpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWm1cgj4yi62YZzfeb4wuyzdfT+OUv/OSBqCb+jmEjM=;
	b=JlIWIYg5+MiCy7YPRg63KrEQa2iApxxINPAp5mPiGRWnAW15UFz8+0JOWY1aH1ahBNpq
	 Ms9B2HCUq3GVUAISh7IMWELuxrHqFkLgH5hCV6yUQ1Dxy54hdVbjxF2D+oOVorn9JxkzV
	 LIJvjlXyaXavkbAEjVsweNgbW7aTNO4uuKMS80vap5gMC2gyttWeJBli0ctkVRjCdmxFZ
	 nmcD2ZBWDuYPWjN3y6bjHJhHdl50PD87mboNEnVcS7X+1blp2h/6Xxj3zRy8oOuG9SyNw
	 2nTGfuDTFsM+X9NElcROzERqOUGjOqv+XzmClHS6fERwvTmMeEivOeWOhKHU4dAKFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qeBMz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6194606A33D
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 18:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qeBMz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9021F000D9;
	Mon, 21 Dec 2026 18:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876097;
	bh=pWm1cgj4yi62YZzfeb4wuyzdfT+OUv/OSBqCb+jmEjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j3qeBMz3IfyOToXWnlHUfPwUQbG/+J0f1fwSAYzQB1hmQdOck4cc6FzxZZYTVxhqr
	 3Y3rtZgRwEPNCClYU0g7MtDwNckGu5IXAT/9f7kAr1K43mwkKlChZuyG9a7Q0m0YDD
	 QiCxSUDIxvKTZDKDsaxrSryjrrWxAaw9Ou+kFGEE6aWHV2YfR2uLAL4N6LejRhMw22
	 MVLf7ptf59S9EvT0+XMAuaAjXHw2Kj4ApVzQRByCe3LBWr0SKPrPF4JAeMnpOOWs22
	 OOfweOi8LbXUoRh+UziDdHe0x8tdYlXbaBnyp21MfYrwqylvkVXSfBdd0LFkQAeW4z
	 OJhk/iUHHIRpQ==
Message-ID: <sashiko-outbox-282241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] thunderbolt: Switch to use
 acpi_bus_get_primary_device()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221171316.1184659-252-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-252-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:01:36 +0000

> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>=20
> [ Upstream commit 37a78048d6161e13f61ab773dcbd6e7ba965e978 ]
>=20
> Replace acpi_get_first_physical_node() that is slated for removal
> with acpi_bus_get_primary_device() that takes a reference to the
> device it is about to return.
>=20
> This addresses a potential use-after-free that may occur if the
> device returned by acpi_get_first_physical_node() is removed right
> after dropping its ACPI companion's physical_node_lock in that
> function.
>=20
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
> Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>
> Link: https://patch.msgid.link/1941270.atdPhlSkOF@rafael.j.wysocki
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-252-sashal@kernel.org?part=3D1
