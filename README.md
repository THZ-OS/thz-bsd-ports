# THZ-BSD Ports & Official `pkg(8)` Mirror

Repositório oficial de pacotes overlay e servidor de atualização estático do **THZ-BSD Native** (FreeBSD 15.1-RELEASE `amd64`), hospedado 100% em infraestrutura gratuita e open-source via **GitHub Actions (`vmactions/freebsd-vm`) + GitHub Pages**.

## URLs do Mirror

- **Canal `stable`:** `https://thz-os.github.io/thz-bsd-ports/FreeBSD:15:amd64/stable`
- **Canal `rolling`:** `https://thz-os.github.io/thz-bsd-ports/FreeBSD:15:amd64/rolling`
- **Manifesto de release:** `https://thz-os.github.io/thz-bsd-ports/FreeBSD:15:amd64/release-manifest.json`

## Configuração no Cliente (`/usr/local/etc/pkg/repos/THZ-BSD.conf`)

```ucl
THZ-BSD: {
  url: "https://thz-os.github.io/thz-bsd-ports/${ABI}/stable",
  mirror_type: "none",
  enabled: yes,
  priority: 100
}
```

## Assinatura Criptográfica (Opcional)

Para assinar os metadados do repositório `pkg(8)` automaticamente no GitHub Actions, configure o secret `THZ_SIGNING_KEY` com a chave privada RSA/Ed25519 e distribua a chave pública correspondente em `/usr/local/etc/ssl/certs/thz-bsd-pkg.pub`.
