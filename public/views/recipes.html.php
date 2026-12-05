<?php

declare(strict_types=1);

/** @var list<\App\models\Recipe> $recipes */

$renderRecipeList = static function (array $recipes): void {
    ?>
    <main class="recipe-list">
        <h1>Książka przepisów</h1>
        <p class="recipe-list-count">Liczba przepisów: <?= count($recipes) ?></p>
        <?php if ($recipes === []): ?>
            <p>Nie masz jeszcze żadnych przepisów.</p>
        <?php else: ?>
            <ul class="recipe-list-items">
                <?php foreach ($recipes as $recipe): ?>
                    <li class="recipe-list-card">
                        <h2><?= htmlspecialchars($recipe->name, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') ?></h2>
                        <p><?= htmlspecialchars($recipe->category, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') ?></p>
                        <p><?= $recipe->preparationTimeMinutes ?> min · <?= $recipe->servings ?> porcji</p>
                        <?php if ($recipe->description !== null && $recipe->description !== ''): ?>
                            <p><?= htmlspecialchars($recipe->description, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') ?></p>
                        <?php endif; ?>
                    </li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>
    </main>
    <?php
};
?>
<!DOCTYPE html>
<html lang="pl">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Przepisy — SmakPlan</title>

    <link rel="stylesheet" href="../css/recipes-style.css">
</head>

<body>
    <div class="view-desktop">
        <div class="n1">
          <?php $renderRecipeList($recipes); ?>
          <div class="n192">
            <div class="n193">
              <div class="n194">
                <div class="n27">
                  <div class="n195">
                    <p class="n29">Szukaj dań, przepisów lub składników...</p>
                  </div>
                </div>
              </div>
              <div class="n196">
                <div class="n24">
                  <img class="n19" src="../assets/recipes/338242e9f9.svg" alt="">
                </div>
              </div>
            </div>
            <div class="n197">
              <div class="n198">
                <div class="n199">
                  <img class="n19" src="../assets/recipes/7489e4dbf3.svg" alt="">
                </div>
                <div class="n200">
                  <div class="n201">
                  </div>
                </div>
              </div>
              <a class="n202">
                <div class="n203">
                </div>
                <div class="n204">
                  <img class="n19" src="../assets/recipes/78e4ad28ac.svg" alt="">
                </div>
                <div class="n20">
                  <div class="n34">
                    <p class="n10">Nowy przepis</p>
                  </div>
                </div>
              </a>
              <a class="n205">
                <div class="n206">
                  <img class="n207" src="../assets/recipes/8a6ee22aba.png" alt="">
                </div>
              </a>
            </div>
          </div>
          <div class="n208">
            <div class="n209">
              <div class="n184">
                <div class="n210">
                </div>
                <div class="n7">
                  <div class="n3">
                    <div class="n211">
                      <p class="n72">SmakPlan</p>
                    </div>
                  </div>
                  <div class="n3">
                    <div class="n212">
                      <p class="n45">STUDIO</p>
                      <p class="n10">KULINARNE</p>
                    </div>
                  </div>
                </div>
              </div>
              <div class="n213">
                <a class="n214" href="/">
                  <div class="n215">
                    <img class="n19" src="../assets/recipes/24a09e86b0.svg" alt="">
                  </div>
                  <div class="n7">
                    <div class="n216">
                      <p class="n22">Pulpit</p>
                    </div>
                  </div>
                </a>
                <a class="n214" href="/planner">
                  <div class="n217">
                    <img class="n19" src="../assets/recipes/f061bc7631.svg" alt="">
                  </div>
                  <div class="n7">
                    <div class="n216">
                      <p class="n22">Planer posiłków</p>
                    </div>
                  </div>
                </a>
                <a class="n214" href="/shopping">
                  <div class="n199">
                    <img class="n19" src="../assets/recipes/3f6e3bc6d1.svg" alt="">
                  </div>
                  <div class="n7">
                    <div class="n216">
                      <p class="n22">Zakupy i Spiżarnia</p>
                    </div>
                  </div>
                </a>
                <a class="n218" href="/recipes">
                  <div class="n219">
                  </div>
                  <div class="n220">
                    <img class="n19" src="../assets/recipes/b663463161.svg" alt="">
                  </div>
                  <div class="n7">
                    <div class="n221">
                      <p class="n136">Przepisy</p>
                    </div>
                  </div>
                </a>
              </div>
            </div>
            <div class="n222">
              <a class="n223" href="/settings">
                <div class="n224">
                  <img class="n19" src="../assets/recipes/728b0f558c.svg" alt="">
                </div>
                <div class="n7">
                  <div class="n216">
                    <p class="n22">Ustawienia</p>
                  </div>
                </div>
              </a>
              <div class="n225">
                <div class="n89">
                  <div class="n226">
                    <div class="n206">
                      <img class="n207" src="../assets/recipes/8a6ee22aba.png" alt="">
                    </div>
                  </div>
                  <div class="n227">
                    <div class="n73">
                      <div class="n228">
                        <p class="n10">Anna Kowalska</p>
                      </div>
                    </div>
                    <div class="n229">
                      <div class="n230">
                      </div>
                      <div class="n57">
                        <p class="n10">Plan aktywny</p>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="n231">
                  <img class="n19" src="../assets/recipes/54d13a51a1.svg" alt="">
                </div>
              </div>
            </div>
          </div>
        </div>
    </div>

    <div class="view-mobile">
        <div class="n232">
          <?php $renderRecipeList($recipes); ?>
          <div class="n312">
            <div class="n313">
              <div class="n89">
                <div class="n314">
                  <div class="n315">
                    <img class="n19" src="../assets/recipes/8a5ce056c1.svg" alt="">
                  </div>
                </div>
                <div class="n7">
                  <div class="n3">
                    <div class="n211">
                      <p class="n22">SmakPlan</p>
                    </div>
                  </div>
                  <div class="n302">
                    <div class="n3">
                      <div class="n316">
                        <p class="n10">Przepisy</p>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
              <div class="n65">
                <div class="n317">
                  <div class="n318">
                    <img class="n19" src="../assets/recipes/28329e1a2f.svg" alt="">
                  </div>
                  <div class="n319">
                    <div class="n320">
                    </div>
                  </div>
                </div>
                <div class="n321">
                  <div class="n322">
                    <div class="n91">
                      <img class="n19" src="../assets/recipes/b988e4ca8d.svg" alt="">
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <div class="n323">
            <div class="n324">
              <a class="n325" href="/">
                <div class="n215">
                  <img class="n19" src="../assets/recipes/24a09e86b0.svg" alt="">
                </div>
                <div class="n7">
                  <div class="n12">
                    <p class="n10">Pulpit</p>
                  </div>
                </div>
              </a>
              <a class="n325" href="/planner">
                <div class="n217">
                  <img class="n19" src="../assets/recipes/565c278790.svg" alt="">
                </div>
                <div class="n7">
                  <div class="n12">
                    <p class="n10">Planer</p>
                  </div>
                </div>
              </a>
              <a class="n325" href="/shopping">
                <div class="n326">
                  <img class="n19" src="../assets/recipes/cb7a81a336.svg" alt="">
                </div>
                <div class="n7">
                  <div class="n12">
                    <p class="n10">Zakupy</p>
                  </div>
                </div>
              </a>
              <a class="n327" href="/recipes">
                <div class="n220">
                  <img class="n19" src="../assets/recipes/dfb7ce8717.svg" alt="">
                </div>
                <div class="n7">
                  <div class="n57">
                    <p class="n10">Przepisy</p>
                  </div>
                </div>
              </a>
            </div>
          </div>
        </div>
    </div>
</body>

</html>
