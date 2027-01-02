Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.75.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890468;
	b=c/FARe2vC4R9UKgOhW9JGwXicqT65K8zTRdStu95AiYZbkziIc/dznYIMZGHRbANKqga
	 sCB2gVVw6WYz4yempcHoKhcriQXzWNNTR1qmTuDhMQQRJWIV1VvQXA7Z0k+Dxv8BEF5sQ
	 lhjC3c0GVXtRn7QkrMtbRROITGf+rv66WUh4+1wIMyYzF51EneP03gvsKDjjodsESXv2o
	 fOjLCFMrRNkUfRwj87DZo270kkUU8y1E8eYFQ6PqkKZlXrQK26sg2+QvhsgMv9Ao3ysNl
	 v6nuMDjiBos0oegmXHjju174mBQJ8wH67yQoJb2HTh2O5En6VtRSzDJHwOj+jW1qDXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890468;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=4dZE734NlHHlJqot1PoWURnzj/e7OHMbOCDZdNIJ+8g=;
	b=uQeGZd3NqUT1bYpBffQoytb3YCbwYH8Y0+UZ+oGvBBSab+YPJD4/vyd4I0wpQVliNog/
	 TmOwPsefDuWsBOyiDHGCbCxBp4hZqsljXEHg29xv/VVAcoCTleyNp2GNvrhegljbYDgid
	 4wc4OQlXmNeAMAwyc+Z/w1mM1RZct4A8almNssl5oj929DR20gaBux5Xah9UHrfyvk6Q2
	 5USLilAZWa/pqlt+FoTXr2MdjWrsMbUHQ9vUcWMbFfGo4Gj3+CtjIt1W5zF6tHWFHbjlH
	 L5jHJTES5OjS0Vo/aBFB6vxpON2fUnWMY5SZuGTM+5onSNOR8DInLLWr1BKUX+cC2IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arivibes.com;
	spf=pass smtp.mailfrom=arivibes.com;
	dkim=pass header.d=arivibes.com header.i=@arivibes.com header.a=rsa-sha256 header.s=sig1 header.b="B/gYid9b";
	arc=none smtp.remote-ip=57.103.75.63
Received: from outbound.ms.icloud.com (ms-2006h-snip4-11.eps.apple.com [57.103.75.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE4F606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 11:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arivibes.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arivibes.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arivibes.com header.i=@arivibes.com header.a=rsa-sha256 header.s=sig1 header.b=B/gYid9b
Received: from outbound.ms.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-3a-10-percent-0 (Postfix) with ESMTPS id B326918000C1;
	Sat, 02 Jan 2027 11:47:45 +0000 (UTC)
X-ICL-RepId: 01a2d63a-2944-7eaa-bff3-3874cdd1133a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arivibes.com; s=sig1; t=1798890467; x=1830426467; bh=4dZE734NlHHlJqot1PoWURnzj/e7OHMbOCDZdNIJ+8g=; h=Message-ID:Date:MIME-Version:From:Subject:To:Content-Type:x-icloud-hme; b=B/gYid9bh4maFMn7nPn0h6vzOcEC2YImaPifm47AmxSESIPGT6u02icy8X9k+sUgq+SWcq6GVz4x4rUulWks6z1gUHZpOsEsw+RusXLr9aKH8it0xrcI70Lc1IzJHtPwMogugo6s4SrnmhVMmNTjcxe7WahC+BHmZ/BnOSFB0uCk57sVoWwBHOSVptHeCKdtxtN4dJXj0zZ6Gb3e1343bozN4hF6iQ+PwyondeekeKwNegP5/6UXNp32TNQGhzYgcGBZFEtg+qUUi3LTFjANlMLpD781oxlvn3+LC7WY3eOsEUbgg8BpKY1KCcJHkEL5POeU//UNv5WNZU8VI2I7WQ==
mail-alias-created-date: 1680950848911
Received: from [192.168.1.85] (unknown [17.156.208.39])
	by p00-icloudmta-asmtp-us-west-3a-10-percent-0 (Postfix) with ESMTPSA id 658A118000D8;
	Sat, 02 Jan 2027 11:47:42 +0000 (UTC)
Message-ID: <fd53f19a-a328-47c1-93e9-e4f6f3bfe6da@arivibes.com>
Date: Sat, 2 Jan 2027 12:47:39 +0100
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
From: Ariel Elkin <ariel@arivibes.com>
Subject: Direct TB1 support on AMD Pink Sardine via Apple A1790?
To: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com
Cc: linux-usb@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: uoMsIiD1aQsTDeflUW9E63IjTlGSD12X
X-Authority-Info-Out: v=2.4 cv=DOEacCNb c=1 sm=1 tr=0 ts=6b38e3e2
 cx=c_apl:c_pps:t_out a=kRaGL2Q7qLiahLf3O6OaIA==:117
 a=kRaGL2Q7qLiahLf3O6OaIA==:17 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10
 a=6gVrcd9FczAA:10 a=VkNPw1HP01LnGYTKEx00:22 a=51JdnUhQRHFq8RItG6ly:22
 a=fpMW3eChgMEhEGMGJwAh:22 a=NEAV23lmAAAA:8 a=qpY1nkz84Bc4AIOj_X8A:9
 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA0NiBTYWx0ZWRfX7Eo53qMA0ROa
 bOQ/Ni8UDaK0lNeE97nl15U+pIJncpbSbnD7/rMyZ1qZIgj28G61YrCa3K2bc+8pGJ2OE45O36X
 LiTXNQ9pcAucF8Iw3e4EIvQWLQxRRiiue1MdLo3bOGLmiQg2aZgj+xHp117CVrFEJlkw44A0vET
 GlVqzkphtTipdYB4w2tWWbXQbHfDEEaOJTGmo79C5qyY9jgSnlY3cpnG0AHyJgkN+3GdFbvwNKm
 qfLhPhrp/HhJgl3vThQUP1jcTqvhXZ5BIiJvZMtpKk3HMY9ly3Ud3JoAjASwQJWHObQq+u46gs6
 aj98rqOoNEpJ1jfLaV0AAYCpQEs5rTxBkL74W5LjqpyNx9ewqf2ncNHI8mBRzQ=
X-Proofpoint-ORIG-GUID: uoMsIiD1aQsTDeflUW9E63IjTlGSD12X
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA0NiBTYWx0ZWRfX4fxLXOAP9R48
 tgHKN2A7XSLJmx17edWcPPK8YtHnhFD1mNa1G8viHKqcVcFHlmp/NgCbgglc2aWDeH1z4tX4ots
 o0XdieFC8MMXjnZiUMOG3toxoAagrCk=
X-JNJ: AAAAAAABafVcwuc3+01VkUcTQTM5tYPS6x3R6pKE70+dMtlI6oKv/gQMLamIDGz7dxzdyW
 GaOp6dHwNabfzQLUUfRJmn2FJ6npCQJeMQg+K2ONPMdnpFKMZEV0iydBtM5vdpIvbdAb1r
 5wSj0SDfaAQAVegrs487YCkpDm5ZbU9rK2V54T1FaEJwJY+W/M2u43P1I+I+hUCxXdHz7I
 8NpHaQkOSM2mC4yIBTB3Hfu7SckBsl6u1k4nn/rSnx+IBx2zDYOvFBsCOuDpzEYI+3nFt2
 kdH9uaiECo0CMbe92J3nGCzKCJ+6KK9J9KvdovqKPJ1VFldKC7lRguo+S3tK0IIgDpx6J1
 TIRnKz9nI8Yh8pppRjtAkfQ7oht9hkre7iDzJptTV84ozMGR4GVBmNeBwKmtmEOd0+bSpi
 6UVDgFBM97BYU+oSA+s5vlVRwD6oKHWHtnQsPxtB8CQfrRhHG/4txNG0qCuoBDr+U+0aqc
 pbAK/Lw3wl36hN+my3Sgwo2yGFU/MKg6MwkLTqu1hnpjTupafjy11h23PXvljJ6M9M8YuC
 h8K78lX8KmEaW26+8rTUH41Kld7idh39Y1eEK51o2Jaet3Ui+sF8T7TvAPTu4ZfAHHK92Q
 jiLT4zhXTEx1pMyAxzhrROloXBWa9eMTQsM6O/WLo7MGxQ64hN8o56nI/70gNuyW63dVEh
 iblOYWZtSea61va2IoH2pbSk+9M2A++Vqum5nd+zTyKT8dx27WEYzrMBrNlCd6b8uK1m4r
 efLDGhJRNx0GL9ZAp82sD2gSel1Y7Y4u7Dx6uj7iP6G/lAhMyrVMCf+SLQnoWUOkxd/TR5
 ZHUwu0+L67CzeUwQRPTFZ+8eG1KsBVPoc70g/dCnygXJw3NNDMI6x7JK5w+0Unto8rR4Tt
 kkbgqD0I/skjqcJgbG4RlIx4eqYA2B6NCG5KPoLZvr+H0UPQuXRQtLg8dpYSnsJ42LnyWt
 PtOJ+TC38lo+rljylM7dEbpCwypmghP2hm9zdsEgtkP1a/Q542FIXj0m7uL7uJunrAqqGy
 S9GDAa2OhJCPaD8jU4zsCp6fhxfRxKRXUo4eCQ2bQomnPjYI09ktDkO0qbXeDcvMjAjZ9d
 j6T8JY7/UZK9kTE9CGkMHW8NcxMvninNiVxzIHZNTt+C5Sy4jedXqC4ycPVJj2Mq8puAyW
 wCenKNqwS8+1ClA0+Pes2LfXjNJ2Jwfmygg+YmR1v7InIwnPe658paZmKgre6ydWZNDL0/
 x9OYbEF95IMRt/9vcPJuJyLtbsFW9/gj3NmojPliWHgqueFRk5ZeLHjofUFLfUSmVtV7gl
 T0HOGZwE4H

Hi all,

Can Linux bring up a direct Thunderbolt 1 link on AMD Pink Sardine
through Apple's A1790 (TB3 to TB2) adapter, or is there a known
hardware or firmware limitation?

I'm contributing to an open-source Linux driver for Thunderbolt audio
interfaces (https://github.com/rolotrealanis98/open-apollo). On a
MacBook Pro's native TB2 port running Ubuntu, the device enumerates
as 1a00:0002 behind an Intel Port Ridge bridge (8086:1549) and works
correctly.

On my Lenovo Legion 5 15AHP11 (1022:1668/1669, Linux 7.3.10-6-omarchy),
the host reports TBT3 mode and Router Detected. Both lanes read CLd
in every sample, and no downstream router or PCIe endpoint appears.

If Linux can influence lane activation here, where should I look?
I'm happy to provide traces or collect further diagnostics.

Thanks,
Ariel

