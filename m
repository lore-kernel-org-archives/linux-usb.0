Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352442;
	b=DG9mcTm1OkvUWrw4t2KpSviHOBOmbDx6jM9Ni/+Rpsok4RRUlv7z7ENNcVKEotD81kiJ
	 bOMM3hcM//av6ewAU+3zuizGGe/mwk7gcFKvULk6+iC/bGnK0MLGF1f16YrtA5nysUU7W
	 hIeQgjmtPxJrsmYo/pCwqgFJtW5iLYCqRRi9aZTZpMNarmbpsZtDyux/wPDSR5xPfXYrK
	 wpK26djqTFpoD8wRTMMjUUrPVrJxVW0HDlAEWF08zZtfv9XijHYua03US0vJ2v+xx+WwO
	 vnijuiGYDdEmBhwDhGT3uIUmVCn/pDSj0Vf0ey2NWJ9EJL27wb/qFxp6kuglhR0j5/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352442;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=whnMvJWITiHsLurLz9adexUEi7iCPXfoUX5xKltWtZc=;
	b=Db0R8LLZDxSO/iKaPUf3H1xCArOoiw41nFuxqtXhcive10PsXoWjTOPP+S6a9ufZ96cn
	 mMjLNilLGIpiTM/HLUSvBEh4oKJY2vqogB2Jwif8bradYRcHx6TGW2mdohPUmG9TDKR+O
	 NlPTZw7+UHCQJdfy65Ko2EIWjuGaF77doV/42xH8DVVL9Nkc7ROVhyipyozw3h9LHsoWe
	 4GJctb5i8ZeaYlr4idzQNjh9d3M6+qLZA6LtayMzLF0QsOxz7zXrTXLjFb0u3V07FemTg
	 uvwUDhX9SkaauyCBvy6sDhXBzzT9HUoZUD+UVu4PdrI1Vz833MGxQiUa5szGNQvWNPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Pz39FE1Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.60
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012060.outbound.protection.outlook.com [52.101.66.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AAB606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 16:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16AAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Pz39FE1Y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w1MTZqnHeBW3e3mK44HVy0aThjUwUZ53Yc7SqsXixELmftv0PM8LJXiIPT1pttxodhu40FJwivZ+AAfqDl8rA/ju3e/Nn62Sy2W4Ay1qDS908KJ4/iBjm/Gw67mjAQs0/Pmmn6kwY7Xv2ZVssuid0aTlQzXhGgUM97poAU0J5iFhRnOAtZOB4RSrwQUaur4Z6HI+Xh86CFqf6xiGKOTcC8crJ2E8RHGZy8HPoQYWy++LvlSniAsFO46mrbEv7egRQdKL2X84mdfsIncJ3YmfhdyBBaFmGaaBSL2DDfWYyNt3uj162GY1QWqXJEyAC2g2rpOSsF7pCkb+me1l6oAAxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=whnMvJWITiHsLurLz9adexUEi7iCPXfoUX5xKltWtZc=;
 b=x7IHfL7oVTDN4zZa5mSOR6eMMboxImpPpaCCLeQoXmjlFZLm4+zhRpay6uWKhvo7S7mEp3ayB7NP4aVuhXZ9AV2hl5pYuie7kR/jseWSPz4QT7OCCbm3RSqbF0pDVQdV9s4+ZfPhN/PBynonPHg8hJNd/kjrN2TSnIn5GEp+m75arWngCZddUHsIAJoQw/1kkBzkou2cBbExUMqPJlCfI/hfuLTEfP0g9DSiCKCILonlmTuz06r5H94uye81JDmWOIXXtsmyJhHpMxCfwqumVLUqfT6X6G9n/ihDZe+6KhnMQu9etltesO72mQcgQus7j0Zj/90urdoGoxwAqKd/YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.60) smtp.rcpttodomain=oss.qualcomm.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=whnMvJWITiHsLurLz9adexUEi7iCPXfoUX5xKltWtZc=;
 b=Pz39FE1Yo1gF/K/nIZbhCGXOcX/TZktr5X8tgl1rRaUYbkkPU1b62KGSdI4tG7kh3C/K4ZvAzcEUV6knUbx6Iy1Z8+u+qmxMs0JwkJQ27Z3QyMgL+/SpzN4LyPfag62EPHWSRsvZssSJOXLfnYWP1M9d18KDMr4KlOKPSRmLA05A7PQHFNea8plTPILcYVgCbnMuQ82nZfq+0pXZFZqGrG0UZdrUB6XPLoWcfrGog/NbpHAq4OitYqNH4wRCdyS2K/qvb21D/kmP1eA0lEo8xmiEuSQAUc1+M4BOKEnndZUpthLMGHu7wv8MGnKrXN7pkXB0kGzuYjL6XeaXPR5HGg==
Received: from VI4PEPF0000011E.AUTP296.PROD.OUTLOOK.COM (2603:10a6:808:1::8a7)
 by PAVPR10MB6864.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:324::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 16:33:54 +0000
Received: from MI3PEPF0000848E.eurprd03.prod.outlook.com (2603:10a6:298:1::55)
 by VI4PEPF0000011E.outlook.office365.com (2603:10a6:808:1::8a7) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.709.11 via Frontend Transport; Tue, 15 Dec 2026 16:33:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MI3PEPF0000848E.mail.protection.outlook.com (10.167.240.149) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 16:33:53 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:35:27 +0100
Received: from [10.48.86.251] (10.48.86.251) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:33:52 +0100
Message-ID: <a2a4858b-8573-40ec-ac9d-7f3a2a022223@foss.st.com>
Date: Tue, 15 Dec 2026 17:33:52 +0100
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
Subject: Re: [PATCH v5 3/3] usb: dwc3: cascade USB role to PHYs with
 phy_set_mode_ext
To: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>
CC: Marek Vasut <marex@nabladev.com>, <linux-usb@vger.kernel.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Pankaj Dev <pankaj.dev@st.com>
References: <20261215-dwc3-phy-set-mode-ext-v2-v5-0-fbaf1679a0a3@foss.st.com>
 <20261215-dwc3-phy-set-mode-ext-v2-v5-3-fbaf1679a0a3@foss.st.com>
 <43aa4d95-278f-41a3-9702-b7e1be1f0efe@oss.qualcomm.com>
Content-Language: en-US
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
In-Reply-To: <43aa4d95-278f-41a3-9702-b7e1be1f0efe@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848E:EE_|PAVPR10MB6864:EE_
X-MS-Office365-Filtering-Correlation-Id: b1c7ea56-7815-4b1d-2709-08df5ac9350d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|18092099006|22082099003|261022105027099003|10067099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261102130727099003|261009223027099003|11063799006|5023799004|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	JlzwglO5ffXhCfxD9ncJBxGSX2aVYxXlHyFQfGSuxUFi9qEsZzdOdIAgK8+DluqwOSWXomWqPSngJS3TGFVm2Tt4/iA8JCp/ozS0dCDGFetGrsObwYRFc02DOu9bVq+nctwGpzdPx3IlfITDogSbT27vFhRKVIfsaqukOLCN0/LUgYkVkiBBoPs+sA1ln7MSflYbQ5G62Ku69rx8Qovl2oDc9yJZphtcZ8XwLjTj9kM0UzCV7MoCzkDkOgBZevB7DRzQ+LViXEGX2nTZHFhJBOFYSziqKrZzqFmynEJNioiqP5aaV7cthk68kj6whjNhz8o2rwe9CtMnNgCAk2o/bWehVY8MzkZnW+3r+7MEUHDdZSei2AlxXqsa/tmUwRue4qHR1n+nrvqimKCdpBul01thdyR0Ek5gFs6ahH7BNxvOtM+PFv/DiNzdjK45CH0HvKS8LpDx5nfYk+QWutgMj6KBo8KHIU9XYB3qBAnkNr+9cs8P4pOE4sDykgvHoD3KBesSNzfLPpeQBrsNJ3g5RmxlRWoxjRG0gi7xzRISUYJiPxkw2GtM4PFzrvQYxPy7EBtzkchm+xB0PqA/UAsGYMgfHnzDeQyO61B3KkPWaAcNZ7BqShdNEwcqTcP7T2NvIE2YPPjegpyhSvElRXC+K/E6DsN38lWaSjBf5NVV+eXOF5dCH9zxJUpdty3evCtrPHLqVe8Bt+B/lxNX8F/1BA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.60;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(18092099006)(22082099003)(261022105027099003)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102130727099003)(261009223027099003)(11063799006)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CK/unQl0XGK0OmRPS80UMUSO4z3u7Eaqgo9lBYtZw2H8rlD5OqWimdXFd+FcvRCp6Mj+1S4GA8gH4plqLWBpksXFNQsRbDTQBtqVrmlMaBT5e0m6CdhiaDtKYIMboJpQL6N5wbm6is5LtB7Mjl4REjautqqXSayDQuvDw1KmUHNkwChB8srNqQX8i2WFtKdbH0Ur9EeWcBqLWNu+yuxm4DT/ojwTe0kZh6wA9c3cInrPSM9jsSI/TyDIxjJFS4TRdoFekjeyMIwz08mKZFpLr+C9MQ8tBGWfDOmaCug/ZUi4iba5ypl88O7fyiS2h3Qy/cGS2f9Re2b62MSju/Im8CBhdfiSg6I5Y6yb4U6lbKm++3yhWBlDlZ6/raiI91qb9PbXVIqsqlkEI87cK37GNLSRC69SBYv1Wb4OKwXgVDuKXteScekRJ3EnJPAtZoCM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:33:53.4535
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1c7ea56-7815-4b1d-2709-08df5ac9350d
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.60];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB6864

On 12/15/26 16:20, Krishna Kurapati wrote:
> 
> 
> On 12/15/2026 8:28 PM, Fabrice Gasnier wrote:
>> Pass the USB role to the generic PHYs through phy_set_mode_ext(), so
>> role-aware PHYs can update their state on each role-switch event,
>> including USB_ROLE_NONE when the controller mode itself does not change.
>>
>> When the glue sets role_aware_phy:
>> - pass the USB role as submode, including on native OTG role changes,
>> - set the PHYs to host mode before dwc3_host_init(), as xHCI no longer
>>    does it (role_aware_phy implies skip_phy_init),
>> - repeat the PHY mode update on role changes that keep the same mode,
>> - keep requested_role in sync with the requested mode,
>> - use dwc3_set_role() for the configured host/device default, the
>>    initial extcon state and debugfs host/device writes, so the PHYs
>>    never get a stale or unset role.
>> Other platforms keep a 0 submode (as with phy_set_mode()), the existing
>> dwc3_set_mode() calls and glue notifications.
>> Set role_aware_phy for stm32mp25.
>>
>> Aim is to support role-switch for stm32mp25, to properly enable/disable
>> pull-up on D+ and Vbus valid entry of the PHYs depending on usb-role:
>> USB_ROLE_NONE, USB_ROLE_DEVICE or USB_ROLE_HOST.
>>
> 
> IIUC, the submode is not intended for passing the ROLE although dwc3 doesn't yet define anything for
> submode.

Hi Krishna,

The submode is a generic int (unstructured). It's used for various purpose (ETH, USB...). I can see
it's used for the same purpose, e.g. usb_role (USB_ROLE_NONE / USB_ROLE_DEVICE / USB_ROLE_HOST) in
some tegra PHYs:
- drivers/phy/tegra/xusb-tegra186.c
- drivers/phy/tegra/xusb-tegra210.c
Of course, its meaning implies it is agreed between the provider PHY/consumer. As you mention,
nothing yet has been defined for dwc3.

> If this is intended for stm32pm25, then instead of affecting all targets,

This is the purpose for *role_aware_phy* flag introduced in this series: not to affect all targets.
It keeps pre-existing behavior for other platforms that don't use it, e.g. call phy_set_mode(,, 0).

> this can be done
> in the glue layer adding hooks while doing set mode. Or another cleaner approach would be to add
> phy_opts for usb and pass on the role information via phy configure.

phy_configure() takes a union phy_configure_opts and that union only has members for MIPI D-PHY, DP,
LVDS and HDMI. There's no USB member. This would require further changes into the PHY core API,
additional phy_configure() calls throughout the dwc3 driver.
Why would this be cleaner ? Or do you have some additional requirements there ?

Best Regards,
Fabrice

> 
> Regards,
> Krishna,
> 
> 
> 
>> Signed-off-by: Pankaj Dev <pankaj.dev@st.com>
>> Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
>> ---
>> Changes in v5:
>> - Enable role_aware_phy for stm32mp25 with a fixup_properties() hook,
>>    since glue drivers no longer provide a dwc3_properties value.
>> - Set role-aware PHYs to host mode before dwc3_host_init(), on role
>>    switch and native OTG paths, as xHCI no longer sets the PHY mode.
>>
>> Changes in v3:
>> - The patch depends on STM32MP2 dwc3-generic-plat glue series
>> - Run the PHY mode update on same-mode role changes only when the glue
>>    sets the new role_aware_phy property (added by the previous patch).
>>    role_aware_phy implies skip_phy_init, so xHCI's usb_add_hcd() no
>>    longer resets the role to USB_ROLE_NONE (Sashiko).
>> - Enable role_aware_phy for stm32mp25 in dwc3-generic-plat
>> - For role_aware_phy, keep requested_role in sync with the requested
>>    mode, so a superseded role is not passed to the PHYs (Sashiko).
>> - For role_aware_phy, use dwc3_set_role() for the initial extcon
>>    state (Sashiko).
>> - Use dwc3_set_role() for the default role and debugfs host/device
>>    writes only for role_aware_phy, so other platforms keep the
>>    existing dwc3_set_mode() calls and glue notifications.
>> - Pass USB_ROLE_HOST/USB_ROLE_DEVICE to the PHYs on native OTG role
>>    changes in dwc3_otg_update() (Sashiko).
>> - Pass the USB role as submode only for role_aware_phy, other platforms
>>    keep a 0 submode as before.
>> - Pass the role through the new dwc3_phy_set_mode() helper rather than
>>    open-coding the PHY loops (Sashiko).
>>
>> Changes in v2:
>> - Rebased on usb-testing as v1 conflicts with "usb: dwc3: Notify the
>>    glue of role changes from the mode switch work"
>> - Adaptation, e.g. dropped submode variable and dwc3_set_mode_ext() as
>>    similar implementation exist now, e.g. requested_role variable and
>>    dwc3_set_role().
>> - Handle the debugfs host/device roles
>> ---
>>   drivers/usb/dwc3/core.c              | 50 +++++++++++++++++++++++++++---------
>>   drivers/usb/dwc3/debugfs.c           | 17 +++++++-----
>>   drivers/usb/dwc3/drd.c               | 35 ++++++++++++++++++++-----
>>   drivers/usb/dwc3/dwc3-generic-plat.c |  7 +++++
>>   4 files changed, 84 insertions(+), 25 deletions(-)
>>
>> diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
>> index d2171cc15fdf..89557ebd102e 100644
>> --- a/drivers/usb/dwc3/core.c
>> +++ b/drivers/usb/dwc3/core.c
>> @@ -188,20 +188,25 @@ void dwc3_set_prtcap(struct dwc3 *dwc, u32 mode, bool ignore_susphy)
>>   }
>>   EXPORT_SYMBOL_GPL(dwc3_set_prtcap);
>>   -static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode)
>> +static void dwc3_phy_set_mode(struct dwc3 *dwc, enum phy_mode mode,
>> +                  enum usb_role role)
>>   {
>>       int i;
>>   +    /* Only role-aware PHYs get the USB role, others keep a 0 submode */
>> +    if (!dwc->role_aware_phy)
>> +        role = USB_ROLE_NONE;
>> +
>>       if (mode == PHY_MODE_USB_DEVICE) {
>> -        phy_set_mode(dwc->usb2_generic_phy[0], mode);
>> -        phy_set_mode(dwc->usb3_generic_phy[0], mode);
>> +        phy_set_mode_ext(dwc->usb2_generic_phy[0], mode, role);
>> +        phy_set_mode_ext(dwc->usb3_generic_phy[0], mode, role);
>>           return;
>>       }
>>         for (i = 0; i < dwc->num_usb2_ports; i++)
>> -        phy_set_mode(dwc->usb2_generic_phy[i], mode);
>> +        phy_set_mode_ext(dwc->usb2_generic_phy[i], mode, role);
>>       for (i = 0; i < dwc->num_usb3_ports; i++)
>> -        phy_set_mode(dwc->usb3_generic_phy[i], mode);
>> +        phy_set_mode_ext(dwc->usb3_generic_phy[i], mode, role);
>>   }
>>     static void __dwc3_set_mode(struct work_struct *work)
>> @@ -233,8 +238,20 @@ static void __dwc3_set_mode(struct work_struct *work)
>>       if (!desired_dr_role)
>>           goto out;
>>   -    if (desired_dr_role == dwc->current_dr_role)
>> +    if (desired_dr_role == dwc->current_dr_role) {
>> +        if (!dwc->role_aware_phy)
>> +            goto out;
>> +
>> +        /*
>> +         * Update role-aware PHYs state on each role-switch event, including USB_ROLE_NONE
>> +         * when the controller mode itself does not change.
>> +         */
>> +        if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
>> +            dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
>> +        else if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_DEVICE)
>> +            dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
>>           goto out;
>> +    }
>>         if (desired_dr_role == DWC3_GCTL_PRTCAP_OTG && dwc->edev)
>>           goto out;
>> @@ -290,6 +307,10 @@ static void __dwc3_set_mode(struct work_struct *work)
>>         switch (desired_dr_role) {
>>       case DWC3_GCTL_PRTCAP_HOST:
>> +        /* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
>> +        if (dwc->role_aware_phy)
>> +            dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
>> +
>>           ret = dwc3_host_init(dwc);
>>           if (ret) {
>>               dev_err(dwc->dev, "failed to initialize host\n");
>> @@ -297,7 +318,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>>               if (dwc->usb2_phy)
>>                   otg_set_vbus(dwc->usb2_phy->otg, true);
>>   -            dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
>> +            dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, requested_role);
>>                 if (dwc->dis_split_quirk) {
>>                   reg = dwc3_readl(dwc, DWC3_GUCTL3);
>> @@ -313,7 +334,7 @@ static void __dwc3_set_mode(struct work_struct *work)
>>             if (dwc->usb2_phy)
>>               otg_set_vbus(dwc->usb2_phy->otg, false);
>> -        dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
>> +        dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, requested_role);
>>             ret = dwc3_gadget_init(dwc);
>>           if (ret)
>> @@ -342,9 +363,14 @@ static void __dwc3_queue_mode(struct dwc3 *dwc, u32 mode, enum usb_role role,
>>         spin_lock_irqsave(&dwc->lock, flags);
>>       dwc->desired_dr_role = mode;
>> -    if (notify_glue) {
>> +    /*
>> +     * Role-aware PHYs get requested_role as submode: keep it in sync with
>> +     * the mode, so a superseded role is neither passed to the PHYs, nor
>> +     * to the glue.
>> +     */
>> +    if (notify_glue || dwc->role_aware_phy) {
>>           dwc->requested_role = role;
>> -        dwc->requested_role_pending = true;
>> +        dwc->requested_role_pending = notify_glue;
>>       }
>>       spin_unlock_irqrestore(&dwc->lock, flags);
>>   @@ -1688,7 +1714,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>>             if (dwc->usb2_phy)
>>               otg_set_vbus(dwc->usb2_phy->otg, false);
>> -        dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE);
>> +        dwc3_phy_set_mode(dwc, PHY_MODE_USB_DEVICE, USB_ROLE_DEVICE);
>>             ret = dwc3_gadget_init(dwc);
>>           if (ret)
>> @@ -1700,7 +1726,7 @@ static int dwc3_core_init_mode(struct dwc3 *dwc)
>>             if (dwc->usb2_phy)
>>               otg_set_vbus(dwc->usb2_phy->otg, true);
>> -        dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST);
>> +        dwc3_phy_set_mode(dwc, PHY_MODE_USB_HOST, USB_ROLE_HOST);
>>             ret = dwc3_host_init(dwc);
>>           if (ret)
>> diff --git a/drivers/usb/dwc3/debugfs.c b/drivers/usb/dwc3/debugfs.c
>> index 01ebd73198e0..e66d3f9c4ccc 100644
>> --- a/drivers/usb/dwc3/debugfs.c
>> +++ b/drivers/usb/dwc3/debugfs.c
>> @@ -432,6 +432,7 @@ static ssize_t dwc3_mode_write(struct file *file,
>>       struct seq_file        *s = file->private_data;
>>       struct dwc3        *dwc = s->private;
>>       u32            mode = 0;
>> +    enum usb_role        role = USB_ROLE_NONE;
>>       char            buf[32];
>>         if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
>> @@ -440,16 +441,20 @@ static ssize_t dwc3_mode_write(struct file *file,
>>       if (dwc->dr_mode != USB_DR_MODE_OTG)
>>           return count;
>>   -    if (!strncmp(buf, "host", 4))
>> +    if (!strncmp(buf, "host", 4)) {
>>           mode = DWC3_GCTL_PRTCAP_HOST;
>> -
>> -    if (!strncmp(buf, "device", 6))
>> +        role = USB_ROLE_HOST;
>> +    } else if (!strncmp(buf, "device", 6)) {
>>           mode = DWC3_GCTL_PRTCAP_DEVICE;
>> -
>> -    if (!strncmp(buf, "otg", 3))
>> +        role = USB_ROLE_DEVICE;
>> +    } else if (!strncmp(buf, "otg", 3)) {
>>           mode = DWC3_GCTL_PRTCAP_OTG;
>> +    }
>>   -    dwc3_set_mode(dwc, mode);
>> +    if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
>> +        dwc3_set_mode(dwc, mode);
>> +    else
>> +        dwc3_set_role(dwc, mode, role);
>>         return count;
>>   }
>> diff --git a/drivers/usb/dwc3/drd.c b/drivers/usb/dwc3/drd.c
>> index 55036466ec7a..25a35cd34b3a 100644
>> --- a/drivers/usb/dwc3/drd.c
>> +++ b/drivers/usb/dwc3/drd.c
>> @@ -382,6 +382,12 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>>           dwc3_otg_host_init(dwc);
>>           spin_unlock_irqrestore(&dwc->lock, flags);
>>           dwc3_pre_set_role(dwc, USB_ROLE_HOST);
>> +        /* For role-aware PHYs, turn the PHY into HOST before calling dwc3_host_init */
>> +        if (dwc->role_aware_phy) {
>> +            for (i = 0; i < dwc->num_usb2_ports; i++)
>> +                phy_set_mode_ext(dwc->usb2_generic_phy[i],
>> +                         PHY_MODE_USB_HOST, USB_ROLE_HOST);
>> +        }
>>           ret = dwc3_host_init(dwc);
>>           if (ret) {
>>               dev_err(dwc->dev, "failed to initialize host\n");
>> @@ -390,8 +396,10 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>>                   otg_set_vbus(dwc->usb2_phy->otg, true);
>>               for (i = 0; i < dwc->num_usb2_ports; i++) {
>>                   if (dwc->usb2_generic_phy[i]) {
>> -                    phy_set_mode(dwc->usb2_generic_phy[i],
>> -                             PHY_MODE_USB_HOST);
>> +                    phy_set_mode_ext(dwc->usb2_generic_phy[i],
>> +                             PHY_MODE_USB_HOST,
>> +                             dwc->role_aware_phy ?
>> +                             USB_ROLE_HOST : USB_ROLE_NONE);
>>                   }
>>               }
>>           }
>> @@ -406,7 +414,9 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>>           if (dwc->usb2_phy)
>>               otg_set_vbus(dwc->usb2_phy->otg, false);
>>           if (dwc->usb2_generic_phy[0])
>> -            phy_set_mode(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE);
>> +            phy_set_mode_ext(dwc->usb2_generic_phy[0], PHY_MODE_USB_DEVICE,
>> +                     dwc->role_aware_phy ?
>> +                     USB_ROLE_DEVICE : USB_ROLE_NONE);
>>           dwc3_pre_set_role(dwc, USB_ROLE_DEVICE);
>>           ret = dwc3_gadget_init(dwc);
>>           if (ret)
>> @@ -420,14 +430,17 @@ void dwc3_otg_update(struct dwc3 *dwc, bool ignore_idstatus)
>>   static void dwc3_drd_update(struct dwc3 *dwc)
>>   {
>>       int id;
>> +    u32 mode;
>>         if (dwc->edev) {
>>           id = extcon_get_state(dwc->edev, EXTCON_USB_HOST);
>>           if (id < 0)
>>               id = 0;
>> -        dwc3_set_mode(dwc, id ?
>> -                  DWC3_GCTL_PRTCAP_HOST :
>> -                  DWC3_GCTL_PRTCAP_DEVICE);
>> +        mode = id ? DWC3_GCTL_PRTCAP_HOST : DWC3_GCTL_PRTCAP_DEVICE;
>> +        if (dwc->role_aware_phy)
>> +            dwc3_set_role(dwc, mode, id ? USB_ROLE_HOST : USB_ROLE_DEVICE);
>> +        else
>> +            dwc3_set_mode(dwc, mode);
>>       }
>>   }
>>   @@ -503,15 +516,23 @@ static int dwc3_setup_role_switch(struct dwc3 *dwc)
>>   {
>>       struct usb_role_switch_desc dwc3_role_switch = {NULL};
>>       u32 mode;
>> +    enum usb_role role = USB_ROLE_NONE;
>>         dwc->role_switch_default_mode = usb_get_role_switch_default_mode(dwc->dev);
>>       if (dwc->role_switch_default_mode == USB_DR_MODE_HOST) {
>>           mode = DWC3_GCTL_PRTCAP_HOST;
>> +        role = USB_ROLE_HOST;
>>       } else {
>> +        if (dwc->role_switch_default_mode == USB_DR_MODE_PERIPHERAL)
>> +            role = USB_ROLE_DEVICE;
>>           dwc->role_switch_default_mode = USB_DR_MODE_PERIPHERAL;
>>           mode = DWC3_GCTL_PRTCAP_DEVICE;
>>       }
>> -    dwc3_set_mode(dwc, mode);
>> +
>> +    if (role == USB_ROLE_NONE || !dwc->role_aware_phy)
>> +        dwc3_set_mode(dwc, mode);
>> +    else
>> +        dwc3_set_role(dwc, mode, role);
>>         dwc3_role_switch.fwnode = dev_fwnode(dwc->dev);
>>       dwc3_role_switch.set = dwc3_usb_role_switch_set;
>> diff --git a/drivers/usb/dwc3/dwc3-generic-plat.c b/drivers/usb/dwc3/dwc3-generic-plat.c
>> index 506e20874278..2ae4df13f881 100644
>> --- a/drivers/usb/dwc3/dwc3-generic-plat.c
>> +++ b/drivers/usb/dwc3/dwc3-generic-plat.c
>> @@ -275,8 +275,15 @@ static const struct dwc3_generic_config eic7700_dwc3 =  {
>>       .init = dwc3_eic7700_init,
>>   };
>>   +static void dwc3_stm32mp25_fixup_properties(struct dwc3 *dwc,
>> +                        struct dwc3_properties *props)
>> +{
>> +    props->role_aware_phy = true; /* Implies skip_phy_init */
>> +}
>> +
>>   static const struct dwc3_generic_config stm32mp25_dwc3 =  {
>>       .init = dwc3_stm32mp25_init,
>> +    .fixup_properties = dwc3_stm32mp25_fixup_properties,
>>   };
>>     static const struct of_device_id dwc3_generic_of_match[] = {
>>
> 
> 

